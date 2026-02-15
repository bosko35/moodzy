import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/screens/all_episodes_screen/all_episodes_screen_controller.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllEpisodesScreen extends StatelessWidget {
  final Drama drama;
  final Episode? episode;
  final ReelPageType reelPageType;

  const AllEpisodesScreen({super.key, required this.drama, this.episode, required this.reelPageType});

  @override
  Widget build(BuildContext context) {
    AllEpisodesScreenController controller = Get.put(AllEpisodesScreenController(drama, episode));
    return ReelsScreen(
      episodes: controller.episodes,
      position: 0.obs,
      drama: controller.drama,
      pageType: reelPageType,
      isLoading: controller.isLoading,
    );
  }
}
