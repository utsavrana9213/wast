import 'package:centavizers/cubits/wallet/collect_near_by_reward/collect_near_by_cubit.dart';
import 'package:centavizers/cubits/wallet/collect_near_by_reward/collect_near_by_state.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';


class DiscountBottomSheet extends StatelessWidget {
  final String? sId;
  final String? daily;
  // final String? voucherLink;

  const DiscountBottomSheet({super.key, this.sId, this.daily = '0'});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: DimensHelper.dimens_50),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_60, vertical: DimensHelper.dimens_30),
              width: double.maxFinite,
              decoration: const BoxDecoration(
                color: ColorHelper.primaryColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(DimensHelper.dimens_30)),
              ),
              child: Column(
                children: [
                  // Image.asset(AppImages.coinIcon,
                  //   width: context.globalSize.width / DimensHelper.dimens_3,
                  //   height: context.globalSize.height / DimensHelper.dimens_4,
                  // ),
                  const Text(
                    AppString.congrass,
                    style: TextStyle(color: ColorHelper.whiteColor,
                        fontSize: DimensHelper.dimens_24,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: DimensHelper.dimens_20),
                  const Text(
                    'You’ve unlocked discount',
                    textAlign: TextAlign.center,
                    style:  TextStyle(color: ColorHelper.whiteColor,
                        fontSize: DimensHelper.dimens_18,
                        fontWeight: FontHelper.medium),
                  ),
                  const SizedBox(height: DimensHelper.dimens_20),

                  nearByCollect(sid: sId),


                  const SizedBox(height: DimensHelper.dimens_20),
                ],
              ),
            ),
          ],
        ),
        Positioned(
          right: DimensHelper.dimens_20,
          top: DimensHelper.dimens_30,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(DimensHelper.dimens_8),
              decoration: BoxDecoration(
                color: ColorHelper.secondaryColor,
                borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
              ),
              child: const Icon(Icons.close, size: DimensHelper.dimens_28, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}


//-----waller_near_by_reward_claims-------

Widget nearByCollect({String? sid}) {
  return BlocProvider(
    create: (_) => CollectNearByCubit(),
    child: BlocConsumer<CollectNearByCubit, CollectNearByState>(
        listener: (context, state) {
          if(state is CollectNearByLoaded){
            if(state.collectNearBysModel.voucherLink.toString().isNotEmpty){
              Navigator.pushNamed(context, RouteName.commonWebView,
                arguments: {'url': state.collectNearBysModel.voucherLink ?? "", 'title': ""}
              ).then((value){
                // Navigator.pop(context);
                // Navigator.popAndPushNamed(context, RouteName.wallet);
              });
            }

  //voucherLink
            // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            //   context.read<NearByRewardCubit>().getNearByRewardData();
            // });
          }
          else if (state is CollectNearByError) {
            // toastMessage(AppString.somethingWentWrong);
          }
        },
        builder: (context, state) {
          return CommonButton(
            bgColor: ColorHelper.whiteColor,
            onPress: () {
              if(sid!.isNotEmpty ){
                context.read<CollectNearByCubit>().getCollectNearByData(id: sid);
              } else{
                toastMessage(AppString.somethingWentWrong);
              }
            },
            child:
            state is CollectNearByLoading
                ? loadingButton(color: ColorHelper.primaryColor)
                : arrowButtonRow(
              title: AppString.checkIn,
              fontSize: FontHelper.size_16,
              titleColor: ColorHelper.primaryColor,
              leftIconColor: Colors.transparent,
              rightIconColor: ColorHelper.secondaryColor,
            ),
          );
        }
    ),
  );
}



