import 'package:cine_reel/screens/category_screen/category_screen.dart';
import 'package:cine_reel/screens/drama_screen/widget/drama_card.dart';
import 'package:cine_reel/screens/home_screen/home_heading.dart';
import 'package:cine_reel/screens/home_screen/home_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeCategoriesSections extends StatelessWidget {
  const HomeCategoriesSections({super.key, required this.controller});

  final HomeScreenController controller;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      primary: false,
      shrinkWrap: true,
      itemCount: controller.categories.length,
      padding: EdgeInsets.all(0),
      itemBuilder: (context, index) {
        var category = controller.categories[index];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeading(
              heading: category.title?.tr ?? '',
              onMoreArrowTap: () {
                Get.to(() => CategoryScreen(category: category));
              },
            ),
            SizedBox(
              height: 250,
              child: ListView.builder(
                itemCount: category.contents?.length ?? 0,
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 10),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: DramaCard(drama: (category.contents ?? [])[index]),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
