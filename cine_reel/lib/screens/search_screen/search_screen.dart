import 'package:cine_reel/common/helpers/my_back_button.dart';
import 'package:cine_reel/common/helpers/no_data_view.dart';
import 'package:cine_reel/common/helpers/search_text_field.dart';
import 'package:cine_reel/common/helpers/smart_list_view.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/drama_screen/widget/drama_horizontal_card.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'search_screen_controller.dart';
import 'widget/hot_search_section.dart';
import 'widget/new_arrivals_section.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SearchScreenController controller = Get.put(SearchScreenController());
    return Scaffold(
      body: Obx(
        () => Column(
          children: [
            _TopBar(controller: controller),
            Expanded(
              child: (controller.searchQuery.value.isEmpty)
                  ? SingleChildScrollView(
                      child: Column(
                        spacing: 15,
                        children: [
                          HotSearchSection(controller: controller),
                          NewArrivalsSection(controller: controller),
                        ],
                      ),
                    )
                  : SmartListView(
                      isLoading: controller.isLoading,
                      data: controller.searchedDramas,
                      itemBuilder: (context, item, index) {
                        return DramaHorizontalCard(drama: item);
                      },
                      noDataConfig: NoDataConfig(
                        title: LKeys.noDramas,
                        description: LKeys.noDramasForSearch.trParams({'query': controller.searchQuery.value}),
                      ),
                      onLoadMore: () async {
                        await controller.searchDramas(shouldRefresh: false);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final SearchScreenController controller;

  const _TopBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(width: 5),
              MyBackButton(color: cLightText(context), padding: 15),

              Expanded(
                child: SearchTextField(
                  controller: controller.textEditingController,
                  onChanged: controller.onSearchChange,
                ),
              ),
            ],
          ),

          Padding(
            padding: EdgeInsets.all(5),
            child: Divider(color: cWhite(context).withValues(alpha: 0.1)),
          ),
        ],
      ),
    );
  }
}
