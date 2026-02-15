import 'package:cine_reel/common/helpers/no_data_view.dart';
import 'package:cine_reel/common/helpers/smart_list_view.dart';
import 'package:cine_reel/common/helpers/top_bar.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/drama_category.dart';
import 'package:cine_reel/screens/category_screen/category_screen_controller.dart';
import 'package:cine_reel/screens/drama_screen/widget/drama_horizontal_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryScreen extends StatelessWidget {
  final DramaCategory category;

  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    CategoryScreenController controller = Get.put(CategoryScreenController(category));
    return Scaffold(
      body: Column(
        children: [
          TopBar(title: controller.category.title?.tr ?? ''),

          Expanded(
            child: SmartListView(
              isLoading: controller.isLoading,
              data: controller.dramas,
              itemBuilder: (context, item, index) {
                return DramaHorizontalCard(drama: item);
              },
              onLoadMore: () async {
                await controller.fetchDramasByCategory();
              },
              noDataConfig: NoDataConfig(title: LKeys.noDramas, description: LKeys.noDramasForCategory),
            ),
          ),
        ],
      ),
    );
  }
}
