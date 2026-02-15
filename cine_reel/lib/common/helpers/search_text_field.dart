import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchTextField extends StatefulWidget {
  const SearchTextField({super.key, required this.controller, this.onChanged});

  final TextEditingController controller;
  final Function(String query)? onChanged;

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  RxString text = ''.obs;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      margin: EdgeInsets.symmetric(horizontal: 10),
      decoration: ShapeDecoration(
        shape: StadiumBorder(side: BorderSide(color: cWhite(context).withValues(alpha: 0.1), width: 0.7)),
        color: cSecondaryBG(context),
      ),
      alignment: Alignment.center,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: widget.controller,
              onChanged: (value) {
                text.value = value;
                widget.onChanged?.call(value);
              },
              decoration: InputDecoration(
                hintText: LKeys.searchHere.tr,
                hintStyle: MyTextStyle.outfitLight(color: cTextColor(context).withValues(alpha: .5)),
                border: InputBorder.none,
                counterText: '',
                isDense: true,
                contentPadding: EdgeInsets.symmetric(horizontal: 18),
              ),
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              cursorColor: cPrimaryColor(context),
              style: MyTextStyle.outfitLight(color: cTextColor(context)),
              textInputAction: TextInputAction.newline,
            ),
          ),

          Obx(
            () => GestureDetector(
              onTap: () {
                widget.controller.text = '';
                text.value = '';
                widget.onChanged?.call('');
              },
              child: text.value.isEmpty ? Container() : Icon(Icons.cancel, color: cDisableMenu(context)),
            ),
          ),

          SizedBox(width: 10),
        ],
      ),
    );
  }
}
