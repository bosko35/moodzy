import 'dart:async';

import 'package:flutter/material.dart';

import 'my_debouncer.dart';

/// return true is refresh success
///
/// return false or null is fail
class LoadMoreWidget extends StatefulWidget {
  final Future Function() loadMode;
  final Widget child;

  const LoadMoreWidget({super.key, required this.loadMode, required this.child});

  @override
  State<LoadMoreWidget> createState() => _LoadMoreWidgetState();
}

class _LoadMoreWidgetState extends State<LoadMoreWidget> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        // Ensure we are dealing with a vertical scroll notification
        if (notification is ScrollUpdateNotification && notification.metrics.axis == Axis.vertical) {
          final metrics = notification.metrics;

          final isScrollable = metrics.maxScrollExtent > 0;
          final isScrollingDown = notification.scrollDelta != null && notification.scrollDelta! > 0;
          final isNearBottom = metrics.pixels >= metrics.maxScrollExtent - 50;

          if (isScrollable && isScrollingDown && isNearBottom) {
            if (!isLoading) {
              isLoading = true;
              MyDebouncer.shared.run(() {
                widget.loadMode().then((value) {
                  isLoading = false;
                  if (mounted) {
                    setState(() {});
                  }
                });
              });
            }
          }
        }

        return false; // Allow other listeners to handle the notification
      },
      child: widget.child,
    );
  }
}
