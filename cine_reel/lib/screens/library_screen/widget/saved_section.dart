import 'package:cine_reel/common/helpers/my_corner_radius.dart';
import 'package:cine_reel/common/helpers/no_data_view.dart';
import 'package:cine_reel/common/helpers/smart_list_view.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/screens/drama_screen/widget/drama_horizontal_card.dart';
import 'package:cine_reel/screens/episodes_sheet/widget/episode_horizontal_card.dart';
import 'package:cine_reel/screens/library_screen/widget/saved_section_controller.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SavedSection extends StatelessWidget {
  const SavedSection({super.key});

  @override
  Widget build(BuildContext context) {
    SavedSectionController controller = Get.put(SavedSectionController());
    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Tab(controller),
        Expanded(
          child: Obx(() {
            if (controller.selectedSavedFetchType.value == SavedFetchType.drama) {
              return SmartListView(
                isLoading: controller.isLoading,
                data: controller.savedDramas,
                itemBuilder: (context, item, index) {
                  return DramaHorizontalCard(drama: item);
                },
                noDataConfig: NoDataConfig(title: LKeys.noDramas, description: LKeys.noSavedDramas),
                onRefresh: () async {
                  await controller.fetchDramas(shouldRefresh: true);
                },
              );
            } else {
              return SmartListView(
                isLoading: controller.isLoading,
                data: controller.savedEpisodes,
                itemBuilder: (context, item, index) {
                  return InkWell(
                    onTap: () {
                      Get.to(
                        () => ReelsScreen(
                          episodes: controller.savedEpisodes,
                          position: index.obs,
                          pageType: ReelPageType.saved,
                          isLoading: false.obs,
                        ),
                      );
                    },
                    child: HorizontalEpisodeCard(episode: item),
                  );
                },
                noDataConfig: NoDataConfig(title: LKeys.noEpisodes, description: LKeys.noSavedEpisodes),
                onRefresh: () async {
                  await controller.fetchEpisodes(shouldRefresh: true);
                },
              );
            }
          }),
        ),
      ],
    );
  }
}

class _Tab extends StatelessWidget {
  final SavedSectionController controller;

  const _Tab(this.controller);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: MyCornerRadius(
        radius: 10,
        child: FittedBox(
          child: Row(
            children: [
              _tab(LKeys.drama, SavedFetchType.drama, context),
              _tab(LKeys.episode, SavedFetchType.episodes, context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tab(String title, SavedFetchType savedFetchType, BuildContext context) {
    return Obx(() {
      bool isSelected = controller.selectedSavedFetchType.value == savedFetchType;
      return InkWell(
        onTap: () {
          controller.selectedSavedFetchType.value = savedFetchType;
        },
        child: Container(
          color: cSecondaryBG(context),
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
          child: Text(
            title.tr,
            style: MyTextStyle.outfitLight(
              color: isSelected ? cTextColor(context) : cLightText(context).withValues(alpha: 0.7),
            ),
          ),
        ),
      );
    });
  }
}
