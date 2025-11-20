import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../helpers/color_helper.dart';
import '../helpers/dimens_helper.dart';

class ShimmerCategory extends StatelessWidget {
  const ShimmerCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: DimensHelper.dimens_26,width: DimensHelper.dimens_100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(DimensHelper.dimens_4),
                  color: ColorHelper.grey200,
                ),
              ),
              Container(
                height: DimensHelper.dimens_20,width: DimensHelper.dimens_80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(DimensHelper.dimens_4),
                  color: ColorHelper.grey200,
                ),
              ),
            ],
          ),
        ),

        SizedBox(
            height: DimensHelper.dimens_100,
            child: ListView.separated(
                itemCount: 6,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20, vertical: DimensHelper.dimens_12),
                scrollDirection: Axis.horizontal,
                separatorBuilder: (context, i)=> const SizedBox(width: DimensHelper.dimens_10,),
              itemBuilder: (context, index){
                return Container(
                  alignment: Alignment.bottomLeft,
                  height: DimensHelper.dimens_120,
                  width: DimensHelper.dimens_120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                  ),
                  child: Shimmer.fromColors(
                      direction: ShimmerDirection.ltr,
                      baseColor: ColorHelper.grey100,
                      highlightColor: ColorHelper.grey200,
                      child: Container(
                        height: 120,
                        width: 100,
                        decoration: BoxDecoration(
                            color: ColorHelper.whiteColor,
                            borderRadius: BorderRadius.circular(10)
                        ),
                      )
                  ),
                );
              })
        ),
      ],
    );
  }
}
