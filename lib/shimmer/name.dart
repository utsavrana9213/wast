import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../helpers/color_helper.dart';
import '../helpers/dimens_helper.dart';


class ShimmerName extends StatelessWidget {
  const ShimmerName({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: DimensHelper.dimens_40,
      child: ListView.separated(
        itemCount: 4,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20),
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, i)=> const SizedBox(width: DimensHelper.dimens_12,),
        itemBuilder: (context, index){
          return Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(DimensHelper.dimens_100)
            ),
            child: Shimmer.fromColors(
                direction: ShimmerDirection.ltr,
                baseColor: ColorHelper.grey100,
                highlightColor: ColorHelper.grey200,
                child: Container(
                  height: DimensHelper.dimens_120,
                  width: DimensHelper.dimens_100,
                  decoration: BoxDecoration(
                      color: ColorHelper.whiteColor,
                      borderRadius: BorderRadius.circular(DimensHelper.dimens_50)
                  ),
                )
            ),
          );
        },
      ),
    );
  }
}
