import 'package:cine_reel/common/api_services/user_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/haptic_manager.dart';
import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/common/managers/my_debouncer.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/episode_model/episode_extension.dart';
import 'package:cine_reel/models/user_model/user_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReelController extends BaseController {
  Rx<Episode?> episode = Rx<Episode?>(null);

  // final Drama? drama;
  final int index;

  ReelController(this.episode, this.index);

  // init({Reel? post}) {
  //   reel.update((val) {
  //     val = post;
  //   });
  // }
  //
  // void onProfileTap() {
  //   FocusManager.instance.primaryFocus?.unfocus();
  //   Get.to(() => ProfileScreen(userId: reel.value?.userId ?? 0));
  // }
  //
  void onLikeTap() {
    FocusManager.instance.primaryFocus?.unfocus();

    HapticManager.shared.light();
    episode.update((val) {
      val?.isLiked = (episode.value?.isLiked ?? false) ? false : true;
      val?.likesCount = (episode.value?.isLiked ?? false)
          ? (episode.value?.likesCount ?? 0) + 1
          : (episode.value?.likesCount ?? 0) - 1;
    });

    MyDebouncer.shared.run(() async {
      if (episode.value == null) return Loggers.error('Reel value not found');

      // await DramaService.shared.likeDislikeReel(reelId: reelId);
    });
  }

  void likeWithDoubleTap() {
    FocusManager.instance.primaryFocus?.unfocus();
    HapticManager.shared.light();
    if (episode.value?.isLiked == true) return;
    episode.update((val) {
      val?.isLiked = true;
      val?.likesCount = (episode.value?.likesCount ?? 0) + 1;
    });

    MyDebouncer.shared.run(() async {
      // await ReelService.shared.likeDislikeReel(reelId: reelId);
    });
  }

  void onSaved() {
    FocusManager.instance.primaryFocus?.unfocus();

    HapticManager.shared.light();

    episode.update((val) {
      val?.saveToggle();
    });
    episode.refresh();

    MyDebouncer.shared.run(() async {
      await UserService.shared.editProfile(savedEpisodeIds: SessionManager.shared.getUser()?.getSavedEpisodeIdsList());
    });
  }
  //
  // void onShareTap() {
  //   FocusManager.instance.primaryFocus?.unfocus();
  //   String title = '${reel.value?.user?.fullName ?? ''} on ${appName} : ${reel.value?.description ?? ''}';
  //   BranchManager.shared.share(
  //     title: title,
  //     imageURL: reel.value?.thumbnail ?? '',
  //     data: {Param.reelId: reel.value?.id?.toString() ?? ''},
  //   );
  // }
  //
  // void reportReel() {
  //   Get.bottomSheet(ReportSheet(reel: reel.value), isScrollControlled: true);
  // }
  //
  // void onAudioTap() async {
  //   FocusManager.instance.primaryFocus?.unfocus();
  //   Get.to(() => MusicReelsScreen(music: reel.value?.music));
  // }

  // Future<void> followUnFollowUser(Reel? value) async {
  //   bool isFollowing = value?.user?.followStatus == FollowStatus.iFollowHim;
  //   reel.update((val) {
  //     val?.user?.followingStatus = (isFollowing ? FollowStatus.noFollowNo : FollowStatus.iFollowHim).value;
  //   });
  //   reel.refresh();
  //   MyDebouncer.shared.run(() {
  //     if (isFollowing) {
  //       UserService.shared.unfollowUser(value?.userId ?? 0, () {});
  //     } else {
  //       UserService.shared.followUser(value?.userId ?? 0, () {});
  //     }
  //   });
  // }
}
