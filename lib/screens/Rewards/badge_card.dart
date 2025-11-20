import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class BadgeCard extends StatelessWidget {
  const BadgeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RewardsCubit, RewardsState>(
      buildWhen: (previous, current) => current is! RewardsInitial,
      builder: (context, state) {
        if(state is RewardsLoading)
        {
          return commonBoxShimmer(
            scrollDirection: Axis.vertical,
            gapPadding: const EdgeInsets.all(DimensHelper.dimens_8),
            padding: const EdgeInsets.all(DimensHelper.dimens_20),
          );
        }
        else if (state is RewardsError)
        {return const Center(child: Text("An error occurred while fetching data."));}
        else if (state is RewardsLoaded)
        {
          final  dataList = state.rewardModel.data?? [];
          return dataList.length == 0 ?
          const Center(
              child: Text(AppString.noDataFound,
                  style: TextStyle(
                    color: ColorHelper.primaryColor,
                    fontSize: FontHelper.size_16,
                    fontWeight: FontHelper.bold,
                  ))) :
          AnimationLimiter(
            child: ListView.separated(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemCount: dataList.length,
              separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_14),
              itemBuilder: (context, index) {
                return AnimationConfiguration.staggeredList(
                  position: index,
                  duration: const Duration(milliseconds: 500),
                  child: SlideAnimation(
                    verticalOffset: 50.0,
                    child: FadeInAnimation(
                      child:
                      _buildCardContainer(context, dataList[index]),

                      // Stack(
                      //   children: [
                          // _buildCardContainer(context, dataList[index]),
                          // _buildBadgeImage(context, dataList[index]),
                          // _buildStatusChip(),
                      //   ],
                      // ),
                    ),
                  ),
                );
              },
            ),
          );
        }
        return const SizedBox();
      },
    );


  }


  Widget _buildCardContainer(BuildContext context,  RewardData? data) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: 8.0,
        horizontal: context.globalSize.width / DimensHelper.dimens_20,
        // horizontal: context.globalSize.width / DimensHelper.dimens_10,
      ),
      // padding: EdgeInsets.fromLTRB(
      //   context.globalSize.width / DimensHelper.dimens_8,
      //   context.globalSize.height / DimensHelper.dimens_40,
      //   context.globalSize.width / DimensHelper.dimens_20,
      //   context.globalSize.height / DimensHelper.dimens_40,
      // ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: const [
          BoxShadow(
            color: ColorHelper.secondaryGreyColor,
            spreadRadius: 1.0,
            blurRadius: 4.0,
          ),
        ],
      ),
      child: Row(
        children: [
          customNetworkImage(
              bgColor: Colors.transparent,
              height: context.globalSize.height / DimensHelper.dimens_10,
              width: context.globalSize.width / DimensHelper.dimens_6,
              fit: BoxFit.contain,
              loadingWidget: imageLoadingEffect(),
              imgUrl: data!.badgeImage.toString()??''
          ),
          const SizedBox(width: DimensHelper.dimens_16),
          _buildTextContent(dataValue: data),
          const SizedBox(width: DimensHelper.dimens_10),
          _buildProgressAndDateColumn(dataValue: data),
          const SizedBox(width: DimensHelper.dimens_10),
        ],
      ),
    );
  }

  Widget _buildTextContent({RewardData? dataValue}) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            dataValue?.badgeTitle.toString()??"",
            maxLines: 2,
            style: TextStyle(
              fontSize: FontHelper.size_16,
              color: dataValue?.status?.toString() != "issued"
                  ? ColorHelper.blackColor.withOpacity(0.2)
                  : ColorHelper.black,
              fontWeight: FontHelper.bold,
            ),
          ),
          Text(
            dataValue?.challengeId?.title.toString()??"",
            maxLines: 2,
            style: TextStyle(
              fontSize: FontHelper.size_12,
              color: dataValue?.status?.toString() != "issued"
                  ? ColorHelper.blackColor.withOpacity(0.2)
                  : ColorHelper.greyIcon2Color,
              fontWeight: FontHelper.regular,
            ),
          ),
          // if (badge.stepsRemaining != null)
          //   Text(
          //     "50k More Steps To Get This Badge",
          //     style: TextStyle(
          //       fontSize: 10.0,
          //       color: badge.isLocked
          //           ? ColorHelper.blackColor.withOpacity(0.2)
          //           : ColorHelper.greyIcon2Color,
          //     ),
          //   ),
        ],
      ),
    );
  }

  Widget _buildProgressAndDateColumn({RewardData? dataValue}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // if (badge.stepsRemaining != null)
        //   Stack(
        //     alignment: Alignment.center,
        //     children: [
        //       SizedBox(
        //         width: 40.0,
        //         height: 40.0,
        //         child: CircularProgressIndicator(
        //           value: 0.3,
        //           strokeWidth: 4.0,
        //           backgroundColor: ColorHelper.secondaryColor.withOpacity(0.3),
        //           valueColor: const AlwaysStoppedAnimation<Color>(
        //             ColorHelper.primaryColor,
        //           ),
        //         ),
        //       ),
        //       Text(
        //         "badge.stepsRemaining!,",
        //         style: TextStyle(
        //           fontSize: FontHelper.size_14,
        //           fontWeight: FontWeight.bold,
        //           color: ColorHelper.blackColor.withOpacity(0.2),
        //         ),
        //       ),
        //     ],
        //   ),
        // else
        //   const SizedBox(),
        const SizedBox(height: DimensHelper.dimens_20),
        Text(
          "Issued : ${getDayLabel (dataValue?.issuedAt??"")}",
          style: TextStyle(
            fontSize: FontHelper.size_10,
            color: dataValue?.status?.toString() != "issued"
                ? ColorHelper.blackColor.withOpacity(0.2)
                : ColorHelper.greyIcon2Color,
            fontWeight: FontHelper.regular,
          ),
        ),
      ],
    );
  }

  Widget _buildBadgeImage(BuildContext context,RewardData? data) {

    return Positioned(
      left: DimensHelper.dimens_18,
      top: 0.0,
      bottom: 0.0,
      child:
      customNetworkImage(
          bgColor: Colors.white,
          height: context.globalSize.height / DimensHelper.dimens_16,
          width: context.globalSize.width / DimensHelper.dimens_4,
          fit: BoxFit.fill,
          imgUrl: data!.badgeImage.toString()??''
      ),
      // Image.asset(
      //   AppImages.tempBadge,
      //   width: context.globalSize.height / DimensHelper.dimens_8,
      // ),
    );
  }
}
