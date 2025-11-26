// ignore_for_file: avoid_dynamic_calls

import 'package:flutter/material.dart';

class PaginationScrollController {
  late ScrollController scrollController;
  bool isFetching = false;
  bool stopFetching = false;
  int currentPage = 1;
  double boundaryOffset = 0.5;
  late Function loadAction;

  void init({required Function loadAction, Function? initAction}) {
    if (initAction != null) {
      initAction;
    }
    this.loadAction = loadAction;
    scrollController = ScrollController()..addListener(scrollListener);
  }

  void dispose() {
    scrollController
      ..removeListener(scrollListener)
      ..dispose();
  }

  void scrollListener() {
    if (!stopFetching) {
      //load more data
      if (scrollController.offset >=
              scrollController.position.maxScrollExtent * boundaryOffset &&
          !isFetching) {
        isFetching = true;
        loadAction().then((shouldStop) {
          isFetching = false;
          currentPage++;
          boundaryOffset = 1 - 1 / (currentPage * 2);
          if (shouldStop == true) {
            stopFetching = true;
          }
        });
      }
    }
  }
}
