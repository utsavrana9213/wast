

import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';



class RewardsList extends StatelessWidget {
  final ChallengeData? rewardData;
  const RewardsList({super.key, required this.rewardData});

  @override
  Widget build(BuildContext context) {
    final coinsRewards = rewardData?.rewards
        ?.where((reward) => reward.rewardType == 'coins')
        .toList();
    final discountRewards = rewardData?.rewards
        ?.where((reward) => reward.rewardType == 'discount')
        .toList();
    final badgeRewards = rewardData?.rewards
        ?.where((reward) => reward.rewardType == 'badge')
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (coinsRewards != null && coinsRewards.isNotEmpty) ...[
          const Text(
            "Coins Rewards",
            style: TextStyle(
                fontSize: DimensHelper.dimens_14,
              fontWeight: FontWeight.bold,
              height: DimensHelper.dimens_3
            ),
          ),
          SizedBox(
            height: context.globalSize.height / 10.0,
            child: ListView.builder(
              // padding: EdgeInsets.symmetric(horizontal: DimensHelper.dimens_4),
              // separatorBuilder:  (context, index) {
              //   return SizedBox(width: 20);
              // },
              itemCount: coinsRewards.length,
              itemExtent: context.globalSize.width /2.0,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return _buildRewards(coinsRewards[index]);
              },
            ),
          ),
        ],

        const SizedBox(height: DimensHelper.dimens_30),

        // Discount List
        if (discountRewards != null && discountRewards.isNotEmpty) ...[
          const Text(
            "Discount Rewards",
            style: TextStyle(
                fontSize: DimensHelper.dimens_14,
                fontWeight: FontWeight.bold,
                height: DimensHelper.dimens_3
            ),
          ),
          SizedBox(
            height: context.globalSize.height / 7.5,
            child: ListView.builder(
              itemCount: discountRewards.length,
              itemExtent: context.globalSize.width / 1.4,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return _buildDiscountRewards(discountRewards[index]);
              },
            ),
          ),
        ],

        const SizedBox(height: DimensHelper.dimens_30),

        // Badge List
        if (badgeRewards != null && badgeRewards.isNotEmpty) ...[
          const Text(
            "Badge Rewards",
            style: TextStyle(
                fontSize: DimensHelper.dimens_14,
                fontWeight: FontWeight.bold,
                height: DimensHelper.dimens_3
            ),
          ),
          SizedBox(
            height: context.globalSize.height / 7.5,
            child: ListView.builder(
              itemCount: badgeRewards.length,
              itemExtent: context.globalSize.width / 2.0,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return _buildBadgeRewards(
                  rewardData?.baseUrl ?? "",
                  badgeRewards[index],
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}



Widget _buildRewards(Rewards? reward) {
  return Container(
    // alignment: Alignment.center,
    // height: 200,
    // width: 200,
    padding: const EdgeInsets.symmetric(horizontal:  DimensHelper.dimens_20),
    margin: const EdgeInsets.only(right:  DimensHelper.dimens_20, top: DimensHelper.dimens_2, bottom: DimensHelper.dimens_2, left: DimensHelper.dimens_2),
        // right: DimensHelper.dimens_20,right: DimensHelper.dimens_20, top: DimensHelper.dimens_10, bottom: DimensHelper
        // .dimens_2),
    // width: double.maxFinite,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
      color: ColorHelper.whiteColor,
      boxShadow: [
        BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 1.0,
            spreadRadius: 0.5,
            // offset: Offset(0.0, 0.0),
        ),
      ],
      //   border: Border.all(color: ColorHelper.grey300),
  
    ),
    child: Row(
      children: [
        customAssetImage(imgName:AppImages.coinIcon, height:

        DimensHelper.dimens_46),


        const SizedBox(width: DimensHelper.dimens_14),

        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                // AppString.coins,
                // 'placing',
                reward?.coins.toString()??"",
                // reward?.position??"placing",
                style: const TextStyle(
                  color: ColorHelper.blackColor,
                  fontWeight: FontHelper.bold,
                  fontSize: FontHelper.size_20,
                  // height: DimensHelper.dimens_2
                ),
              ),

             const Text(
                // reward?.coins.toString()??"",
                AppString.coins,
                // '${reward?.coins != null ? "${reward!.coins} Coins" : ""}\n${reward?.giftBitVoucher?.name ?? ''}',

                // Text('${reward?.coins??"" + "Coins"}\n${reward?.giftBitVoucher?.name??''}',
                maxLines: 2,
                style:  TextStyle(
                  color: ColorHelper.greyColor,
                  fontWeight: FontHelper.regular,
                  fontSize: FontHelper.size_14,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}



//--------badge ----------



Widget _buildBadgeRewards(String? baseUrl, Rewards? reward) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal:  DimensHelper.dimens_20),
    margin: const EdgeInsets.only(right:  DimensHelper.dimens_20, top: DimensHelper.dimens_2, bottom: DimensHelper.dimens_2, left: DimensHelper.dimens_2),

    // margin: const EdgeInsets.only(right: DimensHelper.dimens_30),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
      color: ColorHelper.whiteColor,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 1.0,
          spreadRadius: 0.5,
          // offset: Offset(0.0, 0.0),
        ),
      ],
      // border: Border.all(color: ColorHelper.grey300),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        customNetworkImage(
            bgColor: Colors.white,
            height: DimensHelper.dimens_80,
            width: DimensHelper.dimens_80,
            fit: BoxFit.fill,
            imgUrl: "$baseUrl${reward?.badgeImage??""}"
        ),

        const SizedBox(width: DimensHelper.dimens_14),

        Text(reward?.badgeTitle.toString()??"",
          maxLines: 1,
          // overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: ColorHelper.primaryColor,
            fontWeight: FontHelper.bold,
            fontSize: FontHelper.size_16,
          ),
        ),
      ],
    ),
  );
}



//--------discount ----------


Widget _buildDiscountRewards(Rewards? reward) {

  return Container(
    padding: const EdgeInsets.symmetric(horizontal:  DimensHelper.dimens_20),
    // margin: const EdgeInsets.only(right: DimensHelper.dimens_30),
    margin: const EdgeInsets.only(right:  DimensHelper.dimens_20, top: DimensHelper.dimens_2, bottom: DimensHelper.dimens_2, left: DimensHelper.dimens_2),
    // width: double.maxFinite,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
      color: ColorHelper.whiteColor,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 1.0,
          spreadRadius: 0.5,
          // offset: Offset(0.0, 0.0),
        ),
      ],
      // border: Border.all(color: ColorHelper.grey300),

    ),
    child:

    Row(
      children: [
        const CircleAvatar(
          radius:45.0,
          backgroundColor: ColorHelper.primaryColor,
          child: Text(
            'Discount',
            style: TextStyle(
              color: ColorHelper.whiteColor,
              fontWeight: FontHelper.regular,
              fontSize: FontHelper.size_14,
            ),
          )
        ),
        const SizedBox(width: DimensHelper.dimens_14),

        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Criteria ${reward?.rewardCriteria}",
                style: const TextStyle(
                  color: ColorHelper.blackColor,
                  fontWeight: FontHelper.bold,
                  fontSize: FontHelper.size_16,
                  // height: DimensHelper.dimens_2
                ),
              ),

              Text(
                reward?.isManuallyCreated == true
                ? "${reward?.discountOnProduct} discount" : "${reward?.discountAmmount} discount",
                maxLines: 2,
                style: const TextStyle(
                  color: ColorHelper.greyColor,
                  fontWeight: FontHelper.regular,
                  fontSize: FontHelper.size_14,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}





