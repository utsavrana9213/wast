import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class NearRewardCarousel extends StatefulWidget {
  final bool? homeScreen;
  const NearRewardCarousel({super.key, this.homeScreen = false});

  @override
  _NearRewardCarouselState createState() => _NearRewardCarouselState();
}

class _NearRewardCarouselState extends State<NearRewardCarousel> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NearByRewardCubit, NearByRewardState>(
      builder: (context, state) {
        if (state is NearByRewardLoading) {
          return commonBoxShimmer(
            scrollDirection: Axis.vertical,
            itemCount: 1,
            gapPadding: const EdgeInsets.all(DimensHelper.dimens_0),
          );
          // return const Center(child: CircularProgressIndicator());
        } else if (state is NearByRewardLoaded) {
          final rewards = state.nearByRewardsModel.rewardsList;
          if (rewards.isEmpty) {
            if(widget.homeScreen == true){return SizedBox();}
            else{return noDataYet();}
            }
          // Limit to top 5 nearest rewards
          final limitedRewards = rewards.take(5).toList();
          return Column(
            children: [
              CarouselSlider(
                options: CarouselOptions(
                  scrollPhysics: const BouncingScrollPhysics(),
                  height: 10.h,
                  autoPlay: true,
                  autoPlayInterval: const Duration(seconds: 3),
                  enlargeCenterPage: true,
                  viewportFraction: 1.0,
                  onPageChanged: (index, reason) => setState(() => _currentIndex = index),
                ),
                items: limitedRewards.map((reward) {
                  final hasLocation = (reward.locations?.isNotEmpty == true);
                  final loc = hasLocation ? reward.locations!.first : null;
                  final distanceKm = loc?.distanceInKm ?? 0.0;
                  return buildNearRewardCard(
                    sId: reward.sId??"",
                      type: reward.type??"",
                      title: reward.name??"",
                      image: reward.image??"",
                      description: reward.description??"",
                    subtitle: reward.name??"",
                      coins: (reward.coins ?? 0).toString(),
                    distance: distanceKm,
                    // reward.distanceInKm??0.0,
                    location: reward.locations,
                    // reward.location,
                    issuedAt : reward.issuedAt??"",
                      context: context
                  );
                }).toList(),
              ),
              const SizedBox(height: DimensHelper.dimens_10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: limitedRewards.asMap().entries.map((entry) {
                  return GestureDetector(
                    onTap: () => setState(() => _currentIndex = entry.key),
                    child: Container(
                      height: DimensHelper.dimens_10,
                      width: (_currentIndex == entry.key) ? DimensHelper.dimens_24 : DimensHelper.dimens_10,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
                        color: (_currentIndex == entry.key)
                            ? ColorHelper.primaryColor
                            : ColorHelper.greyIcon2Color,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        } else if (state is NearByRewardError) {
          return const Center(child: Text("Failed to load rewards."));
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  Widget buildNearRewardCard({
    required BuildContext context,
    required String sId,
    required String title,
    required String image,
    required String description,
    required String subtitle,
    required String issuedAt,
    required String type,
    required String coins,
    required double distance,
    List<Location>? location,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          RouteName.singleNearByReward,
          arguments: {
            "title": title,
            "description": description,
            "image": image,
            "issuedAt": issuedAt,
            "sId": sId,
            "coins": coins,
            "location": location,
            "distanceInKM": distance,
            "type": type,
          },
        );
      },
      child: Container(
        margin: const EdgeInsets.all(DimensHelper.dimens_4),
        padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_12, vertical: DimensHelper.dimens_8),
        decoration: BoxDecoration(
          color: ColorHelper.whiteColor,
          borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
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
            Container(
              padding: const EdgeInsets.all(DimensHelper.dimens_8),
              decoration: BoxDecoration(
                color: ColorHelper.primaryColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
              ),
              child: const Icon(
                CupertinoIcons.location_solid,
                color: ColorHelper.primaryColor,
                size: FontHelper.size_28,
              ),
            ),
            const SizedBox(width: DimensHelper.dimens_12),
            // Title and Subtitle
              Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min, // Keep column size to minimum
                children: [
                  Text(
                    title,  // Now shows the actual reward name
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: FontHelper.size_14,
                      height: 1.5,
                      color: ColorHelper.blackColor,
                      fontWeight: FontHelper.medium2,
                    ),
                  ),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: FontHelper.size_14,
                      fontWeight: FontHelper.medium,
                      color: ColorHelper.greyIcon2Color,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: DimensHelper.dimens_8),
            // Trailing distance text
            Text(
              "$distance km away",
              style: const TextStyle(
                fontSize: FontHelper.size_12,
                fontWeight: FontHelper.medium2,
                color: ColorHelper.greyIcon2Color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}



noDataYet(){
  return Container(
    width: double.maxFinite,
    margin: const EdgeInsets.symmetric(vertical:  DimensHelper.dimens_4),
    padding: const EdgeInsets.all(DimensHelper.dimens_12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
      boxShadow: const [
        BoxShadow(
          color: ColorHelper.secondaryGreyColor,
          spreadRadius: 1.0,
          blurRadius: 4.0,
        ),
      ],
    ),
    child: const Text(AppString.checkBackSoon,
        style: TextStyle(
            fontSize: FontHelper.size_12,
            fontWeight: FontHelper.bold,
            color: ColorHelper.primaryColor)),
  );
}




