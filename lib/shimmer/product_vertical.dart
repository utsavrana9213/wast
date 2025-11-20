import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../helpers/color_helper.dart';
import '../helpers/dimens_helper.dart';


class ShimmerProductVertical extends StatelessWidget {
  const ShimmerProductVertical({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate:   const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: DimensHelper.dimens_16,
          crossAxisSpacing: DimensHelper.dimens_16,
          childAspectRatio: 1/1.2
      ),
      padding: const EdgeInsets.all(DimensHelper.dimens_20), // padding around the grid
      itemCount: 3, // total number of items
      itemBuilder: (context, index) {
        return Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(DimensHelper.dimens_12)
          ),
          child: Shimmer.fromColors(
              direction: ShimmerDirection.ltr,
              baseColor: ColorHelper.grey100,
              highlightColor: ColorHelper.grey200,
              child: Container(
                decoration: BoxDecoration(
                    color: ColorHelper.whiteColor,
                    borderRadius: BorderRadius.circular(DimensHelper.dimens_12)
                ),
              )
          ),
        );
      },
    );
  }
}
