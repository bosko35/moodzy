import 'package:cine_reel/utilities/color_res.dart';
import 'package:flutter/material.dart';

class MyRefreshIndicator extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final Widget child;
  final bool shouldRefresh;

  const MyRefreshIndicator({super.key, required this.onRefresh, required this.child, this.shouldRefresh = true});

  @override
  Widget build(BuildContext context) {
    if (shouldRefresh) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        color: cPrimaryColor(context),
        backgroundColor: cSecondaryBG(context),
        triggerMode: RefreshIndicatorTriggerMode.anywhere,
        child: child,
      );
    } else {
      return child;
    }
  }
}
