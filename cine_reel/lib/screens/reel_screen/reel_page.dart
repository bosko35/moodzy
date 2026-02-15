import 'dart:ui';

import 'package:cine_reel/common/helpers/my_loader.dart';
import 'package:cine_reel/common/helpers/svg_icon.dart';
import 'package:cine_reel/common/managers/double_click_like.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/episode_model/episode_extension.dart';
import 'package:cine_reel/screens/reel_screen/widget/reel_description_section.dart';
import 'package:cine_reel/screens/reel_screen/widget/reel_lock_overlay.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../utilities/my_images.dart';
import 'reel_page_controller.dart';
import 'widget/reel_side_button_list.dart';

class ReelPage extends StatelessWidget {
  final bool shouldShowDescription;
  final ReelsScreenController reelsScreenController;
  final ReelPlayerEntry? entry;
  final RxBool isPlaying; // 👈 add this
  final VoidCallback onPlayPause; // 👈 add this
  final int index;

  const ReelPage({
    super.key,
    required this.shouldShowDescription,

    // required this.episode,
    this.entry,
    required this.isPlaying,
    required this.onPlayPause,
    required this.reelsScreenController,
    required this.index,
    // required this.drama,
  });

  @override
  Widget build(BuildContext context) {
    Episode? episode = reelsScreenController.episodes[index];
    final controller = Get.put(ReelController(episode.obs, index), tag: '${episode.id}');

    return Scaffold(
      backgroundColor: cBgColor(context),
      resizeToAvoidBottomInset: false,
      body: VisibilityDetector(
        onVisibilityChanged: (VisibilityInfo info) {
          VideoPlayerController? videoPlayer = entry?.controller;
          if (videoPlayer?.value.isPlaying == false || videoPlayer == null) {
            reelsScreenController.resetHideTimer();
          }
          if (!episode.isUnlocked.value) return;
          var visiblePercentage = info.visibleFraction * 100;
          if (videoPlayer?.value.isInitialized == true) {
            if (visiblePercentage > 50) {
              videoPlayer?.play();
            } else {
              videoPlayer?.pause();
            }
          }
        },
        key: Key('key_${episode.content ?? ''}'),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            MyLoader(),
            DoubleClickLikeAnimator(
              onAnimation: controller.likeWithDoubleTap,
              onTap: reelsScreenController.toggleSideOptions,
              child: ClipRect(
                child: entry?.controller != null
                    ? CustomCacheVideoPlayer(videoPlayer: entry?.controller, onPlayPause: onPlayPause)
                    : Container(),
              ),
            ),
            Obx(
              () => AnimatedOpacity(
                duration: Duration(milliseconds: 100),
                opacity: reelsScreenController.showSideOptions.value ? 1 : 0,
                child: IgnorePointer(
                  ignoring: !reelsScreenController.showSideOptions.value,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Stack(alignment: Alignment.bottomCenter, children: []),
                      InkWell(
                        onTap: onPlayPause,
                        child: PlayAnimationButton(isPlaying: isPlaying),
                      ),

                      if (shouldShowDescription)
                        Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IgnorePointer(
                              child: Container(
                                width: double.infinity,
                                height: 200,
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Colors.transparent, Colors.black87],
                                    begin: Alignment.topCenter,
                                    end: AlignmentDirectional.bottomCenter,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      Obx(
                        () => AnimatedOpacity(
                          duration: Duration(milliseconds: 100),
                          opacity: reelsScreenController.showSideOptions.value ? 1 : 0,
                          child: IgnorePointer(
                            ignoring: !reelsScreenController.showSideOptions.value,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                if (shouldShowDescription)
                                  Expanded(child: ReelDescriptionSection(reelsScreenController: reelsScreenController)),
                                ReelSideButtonList(
                                  controller: controller,
                                  reelsScreenController: reelsScreenController,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            if (!episode.isUnlocked.value)
              ReelLockOverlay(controller: controller, reelsScreenController: reelsScreenController),
            
            // DEBUG OVERLAY
            Positioned(
              top: 100,
              left: 20,
              child: Obx(() {
                 final player = entry?.controller;
                 if (player == null) return Text("Player is NULL", style: TextStyle(color: Colors.red, fontSize: 16));
                 return Container(
                   padding: EdgeInsets.all(8),
                   color: Colors.black54,
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Text("Init: ${player.value.isInitialized}", style: TextStyle(color: Colors.green)),
                       Text("Playing: ${player.value.isPlaying}", style: TextStyle(color: Colors.green)),
                       Text("Buffering: ${player.value.isBuffering}", style: TextStyle(color: Colors.green)),
                       Text("Dur: ${player.value.duration}", style: TextStyle(color: Colors.green)),
                       Text("Pos: ${player.value.position}", style: TextStyle(color: Colors.green)),
                       Text("Error: ${player.value.errorDescription}", style: TextStyle(color: Colors.red)),
                       Text("URL: ${player.dataSource}", style: TextStyle(color: Colors.yellow, fontSize: 10)),
                     ],
                   ),
                 );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomCacheVideoPlayer extends StatelessWidget {
  final VideoPlayerController? videoPlayer;
  final VoidCallback onPlayPause;

  const CustomCacheVideoPlayer({super.key, required this.videoPlayer, required this.onPlayPause});

  @override
  Widget build(BuildContext context) {
    if (videoPlayer != null && videoPlayer?.value.isInitialized == true) {
      final videoSize = (videoPlayer?.value.size)!;
      final fitType = videoSize.width < videoSize.height ? BoxFit.cover : BoxFit.fitWidth;
      return Container(
        color: cBgColor(context),
        child: SizedBox.expand(
          child: FittedBox(
            fit: fitType,
            child: SizedBox(width: videoSize.width, height: videoSize.height, child: VideoPlayer((videoPlayer)!)),
          ),
        ),
      );
    } else {
      return MyLoader();
    }
  }
}

class PlayAnimationButton extends StatelessWidget {
  final RxBool isPlaying;

  const PlayAnimationButton({super.key, required this.isPlaying});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(color: cBlack(context).withValues(alpha: 0.4), shape: BoxShape.circle),
            alignment: Alignment.center,
            child: SvgIcon(
              iconName: isPlaying.value ? MyImages.icPause : MyImages.icPlay,
              width: 25,
              height: 25,
              color: cWhite(context),
            ),
          ),
        ),
      ),
    );
  }
}
