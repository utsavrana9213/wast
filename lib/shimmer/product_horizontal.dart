import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../helpers/color_helper.dart';
import '../helpers/dimens_helper.dart';


class ShimmerProductHorizontal extends StatelessWidget {
  const ShimmerProductHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: DimensHelper.dimens_174,
      child: ListView.separated(
        itemCount: 5,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20),
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, i)=> const SizedBox(width: DimensHelper.dimens_12,),
        itemBuilder: (context, index){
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
                  height: DimensHelper.dimens_150,
                  width: DimensHelper.dimens_120,
                  decoration: BoxDecoration(
                      color: ColorHelper.whiteColor,
                      borderRadius: BorderRadius.circular(DimensHelper.dimens_12)
                  ),
                )
            ),
          );
        },
      ),
    );
  }
}
