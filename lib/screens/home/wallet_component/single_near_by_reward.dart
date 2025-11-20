import 'package:centavizers/components/congrass_bottom_sheet.dart';
import 'package:centavizers/screens/home/notification_screen.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

import '../../../components/map_alert_dialog_box.dart';

class SingleNearByReward extends StatelessWidget {
  final Map argument;

  const SingleNearByReward({super.key, required this.argument});

  @override
  Widget build(BuildContext context) {
    return
      // WillPopScope(
      // onWillPop: () async {
      //   Navigator.pop(context);
      //   await Navigator.pushReplacementNamed(context, RouteName.wallet);
      //   return false;
      // },
      // child:
      Scaffold(
        appBar: AppBar(
          leading: const BackButtonWidget(),
          //     onPress: () async{
          //   Navigator.pop(context);
          //   await Navigator.pushReplacementNamed(context, RouteName.wallet);
          // }),
          actions: [
            Container(
              padding: const EdgeInsets.all(DimensHelper.dimens_8),
              margin: const EdgeInsets.only(right: DimensHelper.dimens_20),
              decoration: BoxDecoration(
                  color: ColorHelper.coinChipColor,
                  borderRadius: BorderRadius.circular(DimensHelper.dimens_20)
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("${StorageHelper().getWalletBalance()} ",
                    style: const TextStyle(fontSize: FontHelper.size_16, fontWeight: FontWeight.bold, color: ColorHelper.primaryColor),
                  ),
                  customAssetImage(
                    imgName: AppImages.coinIcon,
                    bgColor: Colors.transparent,
                    width: context.globalSize.width / DimensHelper.dimens_16,
                  )
                ],
              ),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(DimensHelper.dimens_30),
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [

                buildBannerImage(context: context, image: argument['image']??""),
        // customAssetImage(
                //     imgName: AppImages.tempBannerImg1,
                //     height: 20.0.h,
                //     width: double.maxFinite,
                //     boxFit: BoxFit.fill
                // ),

                Positioned(
                  right: DimensHelper.dimens_8,
                  bottom: DimensHelper.dimens_8,
                  child: Container(decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                      color: ColorHelper.whiteColor
                  ),
                    padding: const EdgeInsets.all(DimensHelper.dimens_8),
                    child: Text("Issued At : ${timeAgo(argument["issuedAt"] ?? "NA")}",
                        style: TextStyle(
                          color: ColorHelper.black,
                          fontSize: FontHelper.size_14.sp,
                          fontWeight: FontHelper.medium,
                        )),
                  ),
                )


              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(argument["title"] ?? "",
                      style: const TextStyle(
                        color: ColorHelper.black,
                        fontSize: FontHelper.size_18,
                        fontWeight: FontHelper.bold,
                      )),
                  const SizedBox(height: DimensHelper.dimens_10),
                  // const Text("This data is static.",
                   Text(argument["description"] ?? "",
                      style: const TextStyle(
                        color: ColorHelper.black,
                        fontSize: FontHelper.size_16,
                        fontWeight: FontHelper.medium,
                      )),
                  const SizedBox(height: DimensHelper.dimens_14),
                  const Text(AppString.locationInfo,
                      style: TextStyle(
                        color: ColorHelper.black,
                        fontSize: FontHelper.size_14,
                        fontWeight: FontHelper.medium2,
                      )),
                  // const SizedBox(height: DimensHelper.dimens_2),
                  // currentLocation(),
                  const SizedBox(height: DimensHelper.dimens_10),

                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: argument["location"]?.length ?? 0,
                    separatorBuilder: (context, index) => const Divider(height: DimensHelper.dimens_4),
                    itemBuilder: (context, index) {
                      final location = argument["location"]![index];
                      final lat = location.lat;
                      final long = location.long;
                      return ListTile(
                        onTap: () {
                          showCupertinoMapSheet(context,  argument["location"]);

                          // mapDialog(context,locations: argument["location"]);
                          // openMapWithDirections(
                          //   fromLat: double.parse(StorageHelper().getLat()),
                          //   fromLng: double.parse(StorageHelper().getLong()),
                          //   toLat: location.lat ?? 0.0,
                          //   toLng: location.long ?? 0.0,
                          // );
                        },
                        contentPadding: EdgeInsets.zero,
                        horizontalTitleGap: DimensHelper.dimens_10,
                        leading: const Icon(
                          Icons.location_on,
                          size: DimensHelper.dimens_24,
                          color: ColorHelper.primaryColor,
                        ),
                        title: Text(
                          location.place ?? 'Unknown Location',
                          style: const TextStyle(
                            fontWeight: FontHelper.medium,
                            fontSize: FontHelper.size_14,
                            decoration: TextDecoration.underline,
                            decorationStyle: TextDecorationStyle.wavy,
                          ),
                        ),
                        subtitle: Text(
                          '${location.distanceInKm?.toStringAsFixed(2) ?? '0.00'} km away',
                          style: const TextStyle(fontSize: FontHelper.size_12),
                        ),
                      );
                    },
                  ),

                  // ListTile(
                  //   onTap: () {
                  //     if (argument["location"] != null && argument["location"].coordinates != null && argument["location"].coordinates!.length >= 2) {
                  //       openMapWithDirections(
                  //         fromLat: double.parse(StorageHelper().getLat()),
                  //         fromLng: double.parse(StorageHelper().getLong()),
                  //         toLat: argument["location"].coordinates![1], // latitude
                  //         toLng: argument["location"].coordinates![0], // longitude
                  //       );
                  //     }
                  //   },
                  //   contentPadding: EdgeInsets.zero,
                  //   // visualDensity: VisualDensity.compact,
                  //   horizontalTitleGap: DimensHelper.dimens_10,
                  //   leading: const Icon(Icons.location_on,
                  //       size: DimensHelper.dimens_24,
                  //       color: ColorHelper.primaryColor),
                  //   title: const Text('Downtown Location',
                  //     style: TextStyle(
                  //       fontWeight: FontHelper.medium,
                  //       fontSize: FontHelper.size_14,
                  //       decoration: TextDecoration.underline,
                  //       decorationStyle: TextDecorationStyle.wavy,
                  //     ),
                  //   ),
                  // ),


                  const SizedBox(height: DimensHelper.dimens_14),
                  const Text(
                      'How to Redeem',
                      style: TextStyle(
                        color: ColorHelper.black,
                        fontSize: FontHelper.size_18,
                        fontWeight: FontHelper.medium2,
                      )
                  ),
                  const SizedBox(height: DimensHelper.dimens_8),

                  const Text(
                    '1. When you reach the challenge location, a “Claim” button will appear within a 500-meter radius. Once you\'re in range, simply tap the button to redeem your reward.t\n'
                    '2. Stay within range and give the app a moment to refresh your position. Rewards can only be claimed once you are physically near the designated location.t\n'
                    '3. Tap on the location pin to view your real-time distance from the target.t\n'
                    '4. Make sure your device’s location services are turned on and set to high accuracy mode.',
                    style: TextStyle(
                        color: ColorHelper.greyIcon2Color,
                        fontSize: FontHelper.size_12,
                        fontWeight: FontHelper.medium,
                        height: DimensHelper.dimens_2
                    ),
                  ),
                  const SizedBox(height: DimensHelper.dimens_30),


                  (double.tryParse(argument["distanceInKM"].toString()) ?? 0) >= 0.5
                  ?  const SizedBox() :
                       argument["type"] == "coins"
                      ? collectRewards(
                    sid: argument['sId'].toString(),
                    coin: argument["coins"] ?? "",
                  ) : argument["type"] == "discount"
                      ? checkInDiscountButton(
                    context: context,
                    sid: argument['sId'].toString(),
                  ): argument["type"] == "badge"
                           ? checkInDiscountButton(
                         context: context,
                         sid: argument['sId'].toString(),
                       )
                      : const SizedBox()


                  //type = "coins", "discount", "badge"

                ],
              ),
            ),
          ],
        ),
      );
    // );
  }








  Widget collectRewards({String? sid, coin}) {
    return BlocConsumer<CollectNearByCubit, CollectNearByState>(
        listener: (context, state) {
          if(state is CollectNearByLoaded){
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.of(context).pushNamedAndRemoveUntil(RouteName.bottomBarTabs, (route) => false);
            });
          }
          else if (state is CollectNearByError) {

            // toastMessage(AppString.somethingWentWrong);
          }

        },
        builder: (context, state) {
          return CommonButton(
            bgColor: ColorHelper.primaryColor,
            onPress: () {
              if(sid!.isNotEmpty ){
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) => CongrassBottomSheet(sId: sid, coins: coin ?? "",daily: "location",),
                );
              } else{
                toastMessage(AppString.somethingWentWrong);
              }
            },
            child:
            state is CollectNearByLoading
                ? loadingButton(color: ColorHelper.whiteColor)
                : arrowButtonRow(
              title: AppString.addToWallet,
              titleColor: ColorHelper.whiteColor,
              leftIconColor: Colors.transparent,
              rightIconColor: ColorHelper.secondaryColor,
            ),
          );
        }
    );
  }


  // ---------claim discount

  // checkInDiscountButton({required BuildContext context}) {
  //   return Padding(
  //     padding: const EdgeInsets.all(DimensHelper.dimens_20),
  //     child: CommonButton(
  //       onPress: () {
  //
  //       },
  //       buttonText: AppString.checkIn,
  //     ),
  //   );
  // }

  checkInDiscountButton({context, sid}) {
    return Padding(
      padding: const EdgeInsets.all(DimensHelper.dimens_20),
      child: CommonButton(
        onPress: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (_) => DiscountBottomSheet(sId: sid,daily: "location"),
          );
        },
        buttonText: AppString.checkIn,
        // child: arrowButtonRow(
        //   title: AppString.checkIn,
        //   titleColor: ColorHelper.whiteColor,
        //   leftIconColor: Colors.transparent,
        //   rightIconColor: ColorHelper.secondaryColor,
        // ),
      ),
    );
  }


  //---------claim coins

  checkInButton({context}) {
    return Padding(
      padding: const EdgeInsets.all(DimensHelper.dimens_20),
      child: CommonButton(
        onPress: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (_) => CongrassBottomSheet(sId: argument["sid"], coins: "1010"),
          );
        },
        buttonText: AppString.checkIn,
        // child: arrowButtonRow(
        //   title: AppString.checkIn,
        //   titleColor: ColorHelper.whiteColor,
        //   leftIconColor: Colors.transparent,
        //   rightIconColor: ColorHelper.secondaryColor,
        // ),
      ),
    );
  }
}

