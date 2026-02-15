import 'dart:async';

import 'package:cine_reel/common/api_services/continue_watching_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/extensions/string_extension.dart';
import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/models/continue_watching_episode.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/models/episode_model/episode_extension.dart';
import 'package:cine_reel/screens/episodes_sheet/episodes_sheet.dart';
import 'package:cine_reel/screens/home_screen/home_screen_controller.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class ReelsScreenController extends BaseController {
  RxMap<int, ReelPlayerEntry> players = <int, ReelPlayerEntry>{}.obs;
  Rx<Drama?> rxDrama;
  RxList<Episode> episodes = <Episode>[].obs;
  RxInt position = 0.obs;

  RxDouble videoProgress = 0.0.obs; // 0.0 → start, 1.0 → end
  RxString currentTime = "00:00".obs;
  RxString totalTime = "00:00".obs;
  RxDouble playbackRate = 1.0.obs; // Default normal speed

  RxBool isPlaying = false.obs;
  ReelPageType reelPageType;
  PageController pageController = PageController();
  Future<void> Function()? onFetchMoreData;
  Future<void> Function()? onRefresh;

  List<double> playbackRates = [0.5, 0.75, 1, 1.25, 1.50, 1.75, 2.0];

  // Hide Options
  RxBool showSideOptions = true.obs;
  Timer? _hideTimer;

  Episode? get currentEpisode {
    return episodes[position.value];
  }

  Drama? get drama {
    return rxDrama.value ?? episodes[position.value].drama;
  }

  VideoPlayerController? get currentPlayer {
    return players[position.value]?.controller;
  }

  TextEditingController commentTextController = TextEditingController();

  ReelsScreenController({
    required this.episodes,
    required this.position,
    required this.reelPageType,
    required this.onFetchMoreData,
    required this.onRefresh,
    required this.rxDrama,
  });

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: position.value);
  }

  @override
  void onReady() {
    if (reelPageType == ReelPageType.sideListSheet) {
      Get.bottomSheet(EpisodesSheet(reelsScreenController: this), isScrollControlled: true, ignoreSafeArea: false);
    }
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    _hideTimer?.cancel();
    disposeAllController();
  }

  Future<void> _fetchMoreData() async {
    if (position >= episodes.length - 3) {
      Future.delayed(Duration(seconds: 1), () async {
        await onFetchMoreData?.call().then((value) {
          _initializeControllerAtIndex(position.value + 1);
        });
      });
    }
  }

  void initVideoPlayer(int index) {
    _initializeControllerAtIndex(index);
  }

  void pauseAllPlayers() {
    for (var i in players.keys) {
      _stopControllerAtIndex(i);
    }
  }

  void _playNextReel(int index) {
    pauseAllPlayers();
    _initializeControllerAtIndex(index);
    _initializeControllerAtIndex(index + 1);
    _initializeControllerAtIndex(index - 1);

    _disposeAllExcept(index);
  }

  void _playPreviousReel(int index) {
    pauseAllPlayers();
    _initializeControllerAtIndex(index);
    _initializeControllerAtIndex(index + 1);
    _initializeControllerAtIndex(index - 1);

    _disposeAllExcept(index);
  }

  Future<void> _initializeControllerAtIndex(int index) async {
    if (index < 0 || index >= episodes.length) return;

    ReelPlayerEntry entry = players[index] ?? ReelPlayerEntry();
    if (entry.status == PlayerStatus.initializing || entry.status == PlayerStatus.initialized) {
      return;
    }

    entry.status = PlayerStatus.initializing;
    players[index] = entry;

    final episode = episodes[index];

    // Auto-unlock if required (preserve your original behavior)
    if (episode.isUnlocked.value == false && SessionManager.shared.isAutoUnlockOn()) {
      Loggers.info("🔓🔓🔓 Unlocking the Episode number ${episode.episodeNumber}");
      WalletController wallet = Get.find<WalletController>();
      wallet.unlockEpisodeWithCoin(
        episode: episode,
        onUnlock: () {
          if (index == position.value) {
            _playControllerAtIndex(index);
          }
          Loggers.info("🔓🔓🔓 Unlocked the Episode number ${episode.episodeNumber}");
          episodes[index].isLocked = 0;
          episodes.refresh();
        },
      );
    }

    final url = Uri.parse(episode.content!.addBaseURL());
    Loggers.info("📽️ Video URL: $url");

    final controller = VideoPlayerController.networkUrl(url);

    bool ok = await _tryInitialize(controller, retries: 2);
    if (!ok) {
      Loggers.error("🚨 Could not initialize controller for index $index after retrying.");
      Get.snackbar("Video Error", "Could not load video. Check connection.\n$url", backgroundColor: Colors.red, colorText: Colors.white, duration: Duration(seconds: 5));
      entry.status = PlayerStatus.disposed;
      players[index] = entry;
      return; // stop here
    }
    controller.setLooping(false);
    controller.setPlaybackSpeed(playbackRate.value);

    if (reelPageType == ReelPageType.continueWatching) {
      final homeController = Get.find<HomeScreenController>();
      final continueEpisode = homeController.continueWatchingEpisodes.firstWhereOrNull(
        (element) => element.episode?.id == episode.id,
      );
      if (continueEpisode != null) {
        controller.seekTo(continueEpisode.position);
      }
    }

    void listener() {
      if (index == position.value && controller.value.isInitialized) {
        isPlaying.value = controller.value.isPlaying;

        final pos = controller.value.position;
        final dur = controller.value.duration;

        if (dur.inMilliseconds > 0) {
          videoProgress.value = pos.inMilliseconds / dur.inMilliseconds;
          currentTime.value = _formatTime(pos);
          totalTime.value = _formatTime(dur);
        }

        saveProgress(index);

        if (!controller.value.isPlaying && dur.inMilliseconds > 0 && pos >= dur) {
          if (index + 1 < episodes.length) {
            // small debounce to avoid double navigation in quick succession
            Future.microtask(() {
              if (pageController.hasClients) {
                pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
              }
            });
          }
        }
      }
    }

    controller.addListener(listener);

    entry.controller = controller;
    entry.listener = listener;
    entry.status = PlayerStatus.initialized;
    players[index] = entry;

    Loggers.info("🚀 INITIALIZED $index");

    if (index == position.value) {
      play();
    }
  }

  Future<bool> _tryInitialize(VideoPlayerController controller, {int retries = 2}) async {
    for (int i = 0; i <= retries; i++) {
      try {
        await controller.initialize();
        return true; // success
      } catch (e) {
        Loggers.error("❌ initialize() failed (attempt ${i + 1}) → $e");
        if (i == retries) return false;
        await Future.delayed(const Duration(milliseconds: 300));
      }
    }
    return false;
  }

  Future<void> saveProgress(int index) async {
    final player = players[index]?.controller;
    if (player != null && player.value.isInitialized) {
      final pos = player.value.position;
      final duration = player.value.duration;
      final episode = episodes[index];

      final entry = ContinueWatchingEpisode(
        drama: rxDrama.value ?? drama,
        episode: episode,
        position: pos,
        duration: duration,
      );

      await ContinueWatchingService.saveEpisode(entry);
    }
  }

  void _playControllerAtIndex(int index) {
    final entry = players[index];
    if (entry == null) return;

    final controller = entry.controller;
    Episode episode = episodes[index];
    if (episode.isUnlocked.value == false && SessionManager.shared.isAutoUnlockOn()) {
      Loggers.info("🔓🔓🔓 Unlocking the Episode number ${episode.episodeNumber}");
      WalletController wallet = Get.find<WalletController>();
      wallet.unlockEpisodeWithCoin(
        episode: episode,
        onUnlock: () {
          if (index == position.value) {
            _playControllerAtIndex(index);
          }
          Loggers.info("🔓🔓🔓 Unlocked the Episode number ${episode.episodeNumber}");
          episodes[index].isLocked = 0;
          episodes.refresh();
        },
      );
      return;
    }
    if (episode.isUnlocked.value == false) {
      videoProgress.value = 0;
      currentTime.value = _formatTime(Duration.zero);
      totalTime.value = _formatTime(Duration.zero);
      Loggers.info("🔒 Episode at index $index is locked. Not playing.");
      return;
    }

    if (controller != null && controller.value.isInitialized) {
      controller.play();
      _pauseOtherControllers(index);
      // controller.play();
      isPlaying.value = true;
      resetHideTimer();
      Loggers.info("▶ PLAYING $index");
    }
  }

  void _stopControllerAtIndex(int index) {
    final entry = players[index];
    final controller = entry?.controller;

    if (controller != null && controller.value.isInitialized) {
      controller.pause();
      controller.seekTo(const Duration());
      isPlaying.value = false;
      Loggers.info("⏹ STOPPED $index");
    }
  }

  void _disposeControllerAtIndex(int index) {
    ReelPlayerEntry? entry = players[index];
    if (entry == null) return;
    if (entry.status == PlayerStatus.disposed || entry.status == PlayerStatus.none) return;

    final controller = entry.controller;

    if (controller != null) {
      if (entry.listener != null) {
        controller.removeListener(entry.listener!);
      }
      controller.pause();
      controller.dispose();
    }

    entry.controller = null;
    entry.listener = null;
    entry.status = PlayerStatus.disposed;
    players[index] = entry;

    Loggers.info("🗑 DISPOSED $index");
  }

  Future<void> disposeAllController() async {
    for (var entry in players.entries) {
      final playerPlus = entry.value.controller;

      // ✅ Remove listener
      final listener = entry.value.listener;
      if (listener != null) {
        playerPlus?.removeListener(listener);
      }

      playerPlus?.pause();
      playerPlus?.dispose();
    }

    players.clear();
  }

  void onPageChanged(int index) {
    if (index > position.value) {
      _fetchMoreData();

      _playNextReel(index);
    } else {
      _playPreviousReel(index);
    }

    position.value = index;

    resetHideTimer();

    _playControllerAtIndex(index);
  }

  void unlockEpisode(int index) {
    _playNextReel(index);
    _playControllerAtIndex(index);
  }

  void _disposeAllExcept(int index) {
    final validIndexes = {index - 1, index, index + 1};

    final removeList = players.keys.where((i) => !validIndexes.contains(i)).toList();

    for (final i in removeList) {
      _disposeControllerAtIndex(i);
      players.remove(i);
    }
  }

  void updatePageController(bool reset) {
    if (reset) {
      if (pageController.hasClients) {
        pageController.jumpToPage(0); // Reset to first page
      } else {
        pageController = PageController(initialPage: 0);
      }
    }
  }

  void onRefreshPage() async {
    await onRefresh?.call();
    position.value = 0;
    await disposeAllController();
    initVideoPlayer(0);
  }

  /// Playback
  void setPlaybackRate(double rate) {
    playbackRate.value = rate;

    final entry = players[position.value];
    final controller = entry?.controller;

    if (controller != null && controller.value.isInitialized) {
      controller.setPlaybackSpeed(rate);
    }

    Loggers.info("Playback rate updated to $rate");
  }

  void playPause() {
    final entry = players[position.value];
    final controller = entry?.controller;

    if (controller == null) return;

    if (controller.value.isPlaying) {
      pause();
    } else {
      play();
    }
  }

  void play() {
    _playControllerAtIndex(position.value);
  }

  void pause() {
    final playerController = currentPlayer;

    // Pause others, then play current
    playerController?.pause();
    Loggers.info('⏸️ Paused reel ');
  }

  void seekPlayer(double percent) {
    final entry = players[position.value];
    final controller = entry?.controller;

    if (controller == null || !controller.value.isInitialized || controller.value.duration.inMilliseconds == 0) return;

    final duration = controller.value.duration.inMilliseconds;
    final target = Duration(milliseconds: (duration * percent).toInt());

    final wasPlaying = controller.value.isPlaying;

    controller.seekTo(target).then((_) {
      if (wasPlaying) {
        Future.delayed(const Duration(milliseconds: 100), () {
          play();
        });
      }
    });
  }

  void jumpToEpisode(int index) async {
    Loggers.info("📌 Jumping to episode  at index $index");

    // Dispose old controllers (optional but safe)
    pause();
    await disposeAllController();

    // Update position
    position.value = index;

    // Jump page
    pageController.jumpToPage(index);
  }

  // ----------------------------------------------------------------------
  // UI Functions
  // ----------------------------------------------------------------------

  void resetHideTimer() {
    showSideOptions.value = true;
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (isPlaying.value) {
        showSideOptions.value = false;
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [SystemUiOverlay.bottom]);
      }
    });
  }

  void toggleSideOptions() {
    showSideOptions.value = !showSideOptions.value;

    if (showSideOptions.value) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
      resetHideTimer();
    } else {
      _hideTimer?.cancel();
      if (isPlaying.value) {
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [SystemUiOverlay.bottom]);
      }
    }
  }

  // ----------------------------------------------------------------------
  // Helper
  // ----------------------------------------------------------------------
  String _formatTime(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(d.inMinutes.remainder(60))}:${two(d.inSeconds.remainder(60))}";
  }

  void _pauseOtherControllers(int except) {
    players.forEach((i, entry) {
      if (i != except) entry.controller?.pause();
    });
  }
}

class ReelPlayerEntry {
  VideoPlayerController? controller;
  VoidCallback? listener;
  PlayerStatus status;

  ReelPlayerEntry({this.controller, this.listener, this.status = PlayerStatus.none});
}

enum PlayerStatus { none, initializing, initialized, disposed }
