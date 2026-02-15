import 'package:cine_reel/common/helpers/text_field_heading.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/drama_screen/widget/drama_card.dart';
import 'package:cine_reel/screens/search_screen/search_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewArrivalsSection extends StatelessWidget {
  final SearchScreenController controller;

  const NewArrivalsSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      var arrivals = controller.newArrivals;
      double imageHeight = ((Get.width - 50) / 3) * 1.334;
      return arrivals.isEmpty
          ? Container()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFieldHeading(title: LKeys.newArrivals),
                const SizedBox(height: 5),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: GridView.builder(
                    itemCount: arrivals.length,
                    primary: false,
                    shrinkWrap: true,
                    padding: EdgeInsets.only(bottom: 100),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisExtent: imageHeight + 90,
                    ),
                    itemBuilder: (context, index) {
                      return DramaCard(drama: arrivals[index], height: imageHeight, maxLine: 3);
                    },
                  ),
                ),
              ],
            );
    });
  }
}
