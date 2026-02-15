import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/screens/previews_screen/previews_screen_controller.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PreviewsScreen extends StatelessWidget {
  const PreviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    PreviewsScreenController controller = Get.put(PreviewsScreenController());
    return ReelsScreen(
      episodes: controller.episodes,
      position: 0.obs,
      pageType: ReelPageType.dashboard,
      isLoading: controller.isLoading,
      onFetchMoreData: () async {
        controller.fetchPreviews(isFromRefresh: false);
      },
    );
  }
}
