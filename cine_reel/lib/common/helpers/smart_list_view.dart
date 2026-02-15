import 'package:cine_reel/common/managers/loadmore_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'my_loader.dart';
import 'my_refresh_indicator.dart';
import 'no_data_view.dart';

class SmartListView<T> extends StatelessWidget {
  final RxBool isLoading;
  final RxList<T> data;
  final Future<void> Function()? onRefresh;
  final Future<void> Function()? onLoadMore;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Widget? shimmerItem;
  final NoDataConfig? noDataConfig;
  final int shimmerCount;
  final EdgeInsetsGeometry? listPadding;

  const SmartListView({
    super.key,
    required this.isLoading,
    required this.data,
    required this.itemBuilder,
    this.onRefresh,
    this.onLoadMore,
    this.shimmerItem,
    this.shimmerCount = 10,
    this.noDataConfig,
    this.listPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (isLoading.value && data.isEmpty) {
        return shimmerItem != null
            ? ListView.builder(
                padding: listPadding ?? EdgeInsets.only(bottom: 100),
                itemCount: shimmerCount,
                itemBuilder: (context, index) => shimmerItem ?? const SizedBox.shrink(),
              )
            : MyLoader();
      }

      Widget listView = ListView.builder(
        padding: listPadding ?? EdgeInsets.only(bottom: 100),
        itemCount: data.length,
        itemBuilder: (context, index) {
          return itemBuilder(context, data[index], index);
        },
      );

      if (onLoadMore != null) {
        listView = LoadMoreWidget(loadMode: onLoadMore!, child: listView);
      }

      if (onRefresh != null) {
        listView = MyRefreshIndicator(onRefresh: onRefresh!, child: listView);
      }

      return NoDataView(config: noDataConfig, showShow: data.isEmpty, child: listView);
    });
  }
}
