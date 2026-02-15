import 'package:cine_reel/common/managers/my_debouncer.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class MySwitch extends StatelessWidget {
  final RxBool isOn;
  final Function(bool value)? onChange;

  const MySwitch({super.key, required this.isOn, this.onChange});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          isOn.value = !isOn.value;

          MyDebouncer.shared.run(() {
            if (onChange != null) {
              onChange!(isOn.value);
            }
          });
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          width: 45,
          height: 30,
          alignment: isOn.value ? Alignment.centerRight : Alignment.centerLeft,
          decoration: ShapeDecoration(
            shape: StadiumBorder(),
            color: isOn.value ? cTextColor(context) : cDisableMenu(context),
          ),
          padding: EdgeInsets.all(5),
          child: CircleAvatar(radius: 11, backgroundColor: cSecondaryBG(context)),
        ),
      ),
    );
  }
}
