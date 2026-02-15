import 'package:cine_reel/common/helpers/no_data_view.dart';
import 'package:cine_reel/common/helpers/smart_list_view.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/screens/episodes_sheet/widget/episode_horizontal_card.dart';
import 'package:cine_reel/screens/library_screen/widget/unlock_section_controller.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UnlockSection extends StatelessWidget {
  const UnlockSection({super.key});

  @override
  Widget build(BuildContext context) {
    UnlockSectionController controller = Get.put(UnlockSectionController());
    return SmartListView(
      isLoading: controller.isLoading,
      data: controller.unlockedEpisodes,
      itemBuilder: (context, item, index) {
        return InkWell(
          onTap: () {
            Get.to(
              () => ReelsScreen(
                episodes: controller.unlockedEpisodes,
                position: index.obs,
                pageType: ReelPageType.saved,
                isLoading: false.obs,
              ),
            );
          },
          child: HorizontalEpisodeCard(episode: item),
        );
      },
      noDataConfig: NoDataConfig(title: LKeys.noEpisodes, description: LKeys.noUnlockedEpisode),
      onRefresh: () async {
        await controller.fetchUnlockedEpisodes(shouldRefresh: true);
      },
    );
  }
}
