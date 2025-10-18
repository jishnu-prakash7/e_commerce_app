import 'package:e_commerse/core/utils/size_config.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

Widget buildShimmerGrid() {
  return GridView.builder(
    padding: const EdgeInsets.all(12),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 0.7,
    ),
    itemCount: 6,
    itemBuilder: (context, index) {
      return Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Container(color: Colors.white),
              ),
              Container(
                height: sizeHelper.getWidgetHeight(20),
                margin: EdgeInsets.all(sizeHelper.getWidgetHeight(8)),
                color: Colors.white,
              ),
              Container(
                height: sizeHelper.getWidgetHeight(20),
                margin: EdgeInsets.symmetric(
                    horizontal: sizeHelper.getWidgetWidth(20)),
                color: Colors.white,
              ),
            ],
          ),
        ),
      );
    },
  );
}
