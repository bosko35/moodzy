import 'package:cine_reel/common/helpers/no_data_view.dart';
import 'package:cine_reel/common/helpers/search_text_field.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/category_screen/category_screen.dart';
import 'package:cine_reel/screens/library_screen/widget/categories_section_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    CategoriesSectionController controller = Get.put(CategoriesSectionController());
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SearchTextField(controller: controller.textEditingController, onChanged: controller.onSearchChange),
          SizedBox(height: 5),
          if (controller.searchedCategories.isEmpty)
            Expanded(
              child: NoDataView(
                config: NoDataConfig(
                  title: LKeys.noCategory,
                  description: LKeys.noCategoryForSearch.trParams({'query': controller.searchQuery.value}),
                ),
              ),
            )
          else
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    alignment: WrapAlignment.start,
                    children: [
                      for (final category in controller.searchedCategories)
                        InkWell(
                          onTap: () {
                            Get.to(() => CategoryScreen(category: category));
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: ShapeDecoration(
                              shape: StadiumBorder(),
                              color: cTextColor(context).withValues(alpha: 0.1),
                            ),
                            child: Text(
                              category.title?.tr ?? '',
                              style: MyTextStyle.outfitLight(color: cTextColor(context)),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
