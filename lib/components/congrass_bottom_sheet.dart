import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';


class CongrassBottomSheet extends StatelessWidget {
  final String? sId;
  final String? coins;
  final String? daily;

  const CongrassBottomSheet({super.key, this.sId, this.coins, this.daily = '0'});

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
                  Image.asset(AppImages.coinIcon,
                    width: context.globalSize.width / DimensHelper.dimens_3,
                    height: context.globalSize.height / DimensHelper.dimens_4,
                  ),
                  const Text(
                    AppString.congrass,
                    style: TextStyle(color: ColorHelper.whiteColor,
                        fontSize: DimensHelper.dimens_24,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: DimensHelper.dimens_20),
                  Text(
                    'You’ve earned ${coins ?? '0'} coins for your check-in.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: ColorHelper.whiteColor,
                        fontSize: DimensHelper.dimens_18,
                        fontWeight: FontHelper.medium),
                  ),
                  const SizedBox(height: DimensHelper.dimens_20),

                  daily == "1"
                      ? loginCollectCoins(sid: sId)
                      : daily == "location"
                      ? nearByCollect(sid: sId)
                      : collectCoins(sid: sId),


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


//----rewarded_coin_collection------
Widget collectCoins({String? sid}) {
  return BlocProvider(
    create: (_) => CollectCoinCubit(),
    child: BlocConsumer<CollectCoinCubit, CollectCoinState>(
        listener: (context, state)async{
          if(state is CollectCoinLoaded){
            WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
              context.read<RewardsCubit>().getRewardsData(type: "coin");
            });
          }
          else if (state is CollectCoinError) {
            // toastMessage(AppString.somethingWentWrong);
          }

        },
        builder: (context, state) {
          return CommonButton(
            bgColor: ColorHelper.whiteColor,
            onPress: () {
              if(sid!.isNotEmpty ){
                context.read<CollectCoinCubit>().getCollectCoinData(id: sid);
              } else{
                toastMessage(AppString.somethingWentWrong);
              }
            },
            child:
            state is CollectCoinLoading
                ? loadingButton(color: ColorHelper.primaryColor)
                : arrowButtonRow(
              title: AppString.addToWallet,
              titleColor: ColorHelper.primaryColor,
              leftIconColor: Colors.transparent,
              rightIconColor: ColorHelper.secondaryColor,
            ),
          );
        }
    ),
  );
}


//-----login_claims-------
Widget loginCollectCoins({String? sid}) {
  return BlocBuilder<CollectLoginCoinCubit, CollectLoginCoinState>(
    builder: (context, state) {
      return CommonButton(
        bgColor: ColorHelper.whiteColor,
        onPress: () {
          Navigator.pop(context);
          if (sid != null && sid.isNotEmpty) {
            context.read<CollectLoginCoinCubit>().getCollectLoginCoinData(sId: sid);
          }
          else {
            toastMessage(AppString.somethingWentWrong);
          }
        },
        child: state is CollectLoginCoinLoading
            ? loadingButton(color: ColorHelper.primaryColor)
            : arrowButtonRow(
          title: AppString.addToWallet,
          titleColor: ColorHelper.primaryColor,
          leftIconColor: Colors.transparent,
          rightIconColor: ColorHelper.secondaryColor,
        ),
      );
    },
  );
}


//-----waller_near_by_reward_claims-------

Widget nearByCollect({String? sid}) {
  return BlocProvider(
    create: (_) => CollectNearByCubit(),
    child: BlocConsumer<CollectNearByCubit, CollectNearByState>(
        listener: (context, state) {
          if(state is CollectNearByLoaded){
            Navigator.pop(context);
            Navigator.popAndPushNamed(context, RouteName.wallet);
          }
          // if(state is CollectNearByLoaded){
          //   WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
          //     context.read<NearByRewardCubit>().getNearByRewardData();
          //   });
          // }
          // else if (state is CollectNearByError) {
          //   // toastMessage(AppString.somethingWentWrong);
          // }
        },
        builder: (context, state) {
          return CommonButton(
            bgColor: ColorHelper.whiteColor,
            onPress: () {
              if(sid!.isNotEmpty){
                context.read<CollectNearByCubit>().getCollectNearByData(id: sid);
              }
              else{
                toastMessage(AppString.somethingWentWrong);
              }
            },
            child:
            state is CollectNearByLoading
                ? loadingButton(color: ColorHelper.primaryColor)
                : arrowButtonRow(
              title: AppString.addToWallet,
              titleColor: ColorHelper.primaryColor,
              leftIconColor: Colors.transparent,
              rightIconColor: ColorHelper.secondaryColor,
            ),
          );
        }
    ),
  );
}

