import 'package:carousel_slider/carousel_slider.dart';
import 'package:cine_reel/common/helpers/my_cached_image.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/screens/drama_screen/drama_screen.dart';
import 'package:cine_reel/screens/home_screen/home_screen_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:page_view_dot_indicator/page_view_dot_indicator.dart';

class HomeTopPageview extends StatelessWidget {
  const HomeTopPageview({super.key, required this.controller});

  final HomeScreenController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ClipRect(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 70),
              CarouselSlider.builder(
                itemCount: controller.featuredDramas.length,
                itemBuilder: (context, index, realIndex) {
                  Drama drama = controller.featuredDramas[index];
                  return InkWell(
                    onTap: () {
                      Get.to(() => DramaScreen(drama: drama));
                    },
                    child: AspectRatio(
                      aspectRatio: 0.75,
                      child: MyCachedImage(
                        imageUrl: drama.thumbnail,
                        width: double.infinity,
                        height: double.infinity,
                        cornerRadius: 15,
                        shouldAddBorder: true,
                      ),
                    ),
                  );
                },
                options: CarouselOptions(
                  height: (Get.width / 1.5) * 1.4,
                  aspectRatio: 0.75,
                  enlargeCenterPage: true,
                  enlargeFactor: 0.2,
                  viewportFraction: 0.72,
                  autoPlay: true,
                  enableInfiniteScroll: false,
                  autoPlayInterval: Duration(seconds: 5),
                  onPageChanged: (index, reason) {
                    controller.onPageIndexChange(index);
                  },
                ),
              ),
              SizedBox(height: 20),
              if (controller.featuredDramas.isNotEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 100),
                  child: PageViewDotIndicator(
                    currentItem: controller.selectedPageIndex.value,
                    count: controller.featuredDramas.length,
                    unselectedColor: cWhite(context).withValues(alpha: 0.45),
                    selectedColor: cWhite(context),
                    size: const Size(30, 2),
                    unselectedSize: const Size(30, 2),
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: EdgeInsets.zero,
                    alignment: Alignment.center,
                    fadeEdges: true,
                    boxShape: BoxShape.rectangle,
                    //defaults to circle
                    borderRadius: BorderRadius.circular(5), //only for rectangle shape
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
