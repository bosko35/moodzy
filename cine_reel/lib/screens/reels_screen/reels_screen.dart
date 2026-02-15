import 'package:cine_reel/common/helpers/my_loader.dart';
import 'package:cine_reel/common/helpers/my_refresh_indicator.dart';
import 'package:cine_reel/common/helpers/no_data_view.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/screens/reel_screen/reel_page.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen_controller.dart';
import 'package:cine_reel/screens/reels_screen/widget/reels_bottom_player_slider.dart';
import 'package:cine_reel/screens/reels_screen/widget/reels_top_bar.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';

class ReelsScreen extends StatefulWidget {
  final ReelPageType pageType;
  final RxList<Episode> episodes;
  final Drama? drama;
  final RxInt position;
  final RxBool isLoading;
  final Future<void> Function()? onFetchMoreData;
  final Future<void> Function()? onRefresh;

  const ReelsScreen({
    super.key,
    required this.episodes,
    required this.position,
    required this.pageType,
    this.onFetchMoreData,
    this.onRefresh,
    required this.isLoading,
    this.drama,
  });

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    final controller = Get.put(
      ReelsScreenController(
        episodes: widget.episodes,
        position: widget.position,
        reelPageType: widget.pageType,
        onFetchMoreData: widget.onFetchMoreData,
        onRefresh: widget.onRefresh,
        rxDrama: widget.drama.obs,
      ),

      tag: widget.pageType.withId(),
    );

    return Scaffold(
      backgroundColor: cBgColor(context),
      resizeToAvoidBottomInset: true,
      body: Obx(
        () => Stack(
          fit: StackFit.expand,
          children: [
            Column(
              children: [
                Expanded(
                  child: MyRefreshIndicator(
                    onRefresh: () async {
                      if (widget.onRefresh != null) {
                        controller.onRefreshPage();
                      }
                    },
                    shouldRefresh: widget.onRefresh != null,
                    child: Obx(
                      () => Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          if (controller.episodes.isEmpty)
                            if (widget.isLoading.value) MyLoader() else NoDataView(config: NoDataConfig())
                          else
                            VisibilityDetector(
                              key: Key('reels_list_${controller.reelPageType}'),
                              onVisibilityChanged: (info) {
                                if (info.visibleFraction == 1) {
                                  if (controller.players.isEmpty) {
                                    controller.onPageChanged(controller.position.value);
                                  }
                                } else {
                                  controller.pauseAllPlayers();
                                }
                              },
                              child: Obx(
                                () => PageView.builder(
                                  physics: CustomPageViewScrollPhysics(),
                                  controller: controller.pageController,
                                  itemCount: controller.episodes.length,
                                  onPageChanged: controller.onPageChanged,
                                  scrollDirection: Axis.vertical,
                                  itemBuilder: (context, index) {
                                    return Obx(() {
                                      return ReelPage(
                                        index: index,
                                        reelsScreenController: controller,
                                        entry: controller.players[index],
                                        shouldShowDescription: widget.pageType == ReelPageType.dashboard,
                                        isPlaying: controller.isPlaying,
                                        onPlayPause: controller.playPause,
                                      );
                                    });
                                  },
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),

                if (controller.showSideOptions.value)
                  ReelsBottomPlayerSlider(
                    isFromDashboard: widget.pageType == ReelPageType.dashboard,
                    controller: controller,
                  )
                else
                  SafeArea(
                    top: false,
                    bottom: widget.pageType == ReelPageType.dashboard ? false : true,
                    child: SizedBox(height: widget.pageType == ReelPageType.dashboard ? 2 : 60),
                  ),
              ],
            ),
            if (widget.pageType != ReelPageType.dashboard && controller.showSideOptions.value)
              ReelsTopBar(controller: controller),
          ],
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class CustomPageViewScrollPhysics extends ScrollPhysics {
  const CustomPageViewScrollPhysics({super.parent});

  @override
  CustomPageViewScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return CustomPageViewScrollPhysics(parent: buildParent(ancestor)!);
  }

  @override
  SpringDescription get spring => const SpringDescription(mass: 1, stiffness: 1000, damping: 60);
}
