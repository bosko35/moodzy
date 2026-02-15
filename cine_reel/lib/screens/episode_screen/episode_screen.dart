import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/screens/episode_screen/episode_screen_controller.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EpisodeScreen extends StatelessWidget {
  const EpisodeScreen({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    EpisodeScreenController controller = Get.put(EpisodeScreenController(id));
    return Scaffold(
      body: Obx(() {
        if (controller.episodes.isEmpty) {
          return Container();
        } else {
          return ReelsScreen(
            episodes: controller.episodes,
            drama: controller.drama.value,
            position: controller.position,
            pageType: ReelPageType.share,
            isLoading: controller.isLoading,
          );
        }
      }),
    );
  }
}
