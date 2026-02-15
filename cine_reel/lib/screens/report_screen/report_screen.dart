import 'package:cine_reel/common/helpers/my_text_button.dart';
import 'package:cine_reel/common/helpers/my_text_field.dart';
import 'package:cine_reel/common/helpers/text_field_heading.dart';
import 'package:cine_reel/common/helpers/top_bar.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/screens/report_screen/report_screen_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReportScreen extends StatelessWidget {
  final Episode? episode;
  final Drama? drama;

  const ReportScreen({super.key, required this.episode, required this.drama});

  @override
  Widget build(BuildContext context) {
    ReportScreenController controller = Get.put(ReportScreenController(episode, drama));
    return Scaffold(
      body: Column(
        children: [
          TopBar(title: LKeys.submitReport),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyTextField(
                    heading: LKeys.seriesInformation,
                    placeholder: LKeys.seriesInformation,
                    controller: controller.infoTextController,
                    enable: false,
                  ),
                  SizedBox(height: 15),
                  TextFieldHeading(title: LKeys.selectTypeOfIssue),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: controller.reasons.map((element) {
                        return Obx(() {
                          var isSelected = element.id == controller.selectedReport.value?.id;
                          return InkWell(
                            onTap: () {
                              controller.selectedReport.value = element;
                            },
                            child: ReportReasonTag(isSelected: isSelected, title: element.title ?? ''),
                          );
                        });
                      }).toList(),
                    ),
                  ),
                  SizedBox(height: 15),
                  MyTextField(
                    placeholder: LKeys.explainYourIssueHere,
                    isEditor: true,
                    controller: controller.descriptionTextController,
                  ),
                  SizedBox(height: 15),
                  MyTextField(
                    heading: LKeys.yourEmailAddress,
                    placeholder: LKeys.writeEmailAddressHere,
                    controller: controller.mailTextController,
                  ),
                ],
              ),
            ),
          ),

          SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.only(top: 20),
              child: MyTextButton(title: LKeys.submit, onTap: controller.submitReport),
            ),
          ),
        ],
      ),
    );
  }
}

class ReportReasonTag extends StatelessWidget {
  final String title;

  const ReportReasonTag({super.key, required this.isSelected, required this.title});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
        shape: SmoothRectangleBorder(
          side: BorderSide(color: cWhite(context).withValues(alpha: 0.1), width: 0.5),
          borderRadius: SmoothBorderRadius(cornerRadius: 50, cornerSmoothing: cornerSmoothing),
        ),
        color: isSelected ? cWhite(context) : cSecondaryBG(context),
      ),
      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
      child: Text(title, style: MyTextStyle.outfitLight(color: isSelected ? cBlack(context) : cLightText(context))),
    );
  }
}
