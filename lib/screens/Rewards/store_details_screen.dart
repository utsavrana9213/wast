import 'package:centavizers/components/alert_dialouge.dart';
import 'package:centavizers/cubits/Stores/buy_store_offers_cubit.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/wallet_model/store_listing_model.dart';

class StoreDetails extends StatelessWidget {
  final Items? args;
  final bool offerTag;
  const StoreDetails({super.key, required this.args, required this.offerTag});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButtonWidget(),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DimensHelper.dimens_30),
        child: _buildMainBody(context, args,offerTag),
      ),
    );
  }


}

_buildMainBody(context, Items? data, offerTag) {
  String formattedDate = '';
  try {
    DateTime dateTime = DateTime.parse(data!.expiryDate.toString());
    formattedDate = DateFormat('MMM d, yyyy').format(dateTime);
  } catch (e) {
    formattedDate = '';
  }
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Stack(
        children: [
          buildBannerImage(context:context, image: data?.image.toString() ?? ""),
          (formattedDate.isEmpty || formattedDate.toString() == 'null')  ? const SizedBox():
          Positioned(
            right: DimensHelper.dimens_8,
            bottom: DimensHelper.dimens_8,
            child: Container(decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                color: ColorHelper.whiteColor
            ),
              padding: const EdgeInsets.all(DimensHelper.dimens_8),

              child: Text("Valid till: $formattedDate",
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
            Text(data?.name ?? "",
                style: const TextStyle(
                  color: ColorHelper.black,
                  fontSize: FontHelper.size_18,
                  fontWeight: FontHelper.bold,
                )),
            const SizedBox(height: DimensHelper.dimens_10),

            Text(data?.description ?? "", style: const TextStyle(
                  color: ColorHelper.black,
                  fontSize: FontHelper.size_16,
                  fontWeight: FontHelper.medium,
                )),
            const SizedBox(height: DimensHelper.dimens_14),
            // const Text(AppString.locationInfo,
            //     style: TextStyle(
            //       color: ColorHelper.black,
            //       fontSize: FontHelper.size_14,
            //       fontWeight: FontHelper.medium2,
            //     )),
            // // const SizedBox(height: DimensHelper.dimens_2),
            // // currentLocation(),
            // const SizedBox(height: DimensHelper.dimens_10),
            // const ListTile(
            //   contentPadding: EdgeInsets.zero,
            //   // visualDensity: VisualDensity.compact,
            //   horizontalTitleGap: DimensHelper.dimens_10,
            //   leading: Icon(Icons.location_on,
            //       size: DimensHelper.dimens_24,
            //       color: ColorHelper.primaryColor),
            //
            //   // title: Text(StorageHelper().getLocation() ?? 'Downtown Location',
            //   title:  Text('Downtown Location',
            //     style:  TextStyle(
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
              '1. Browse the list of participating brands and select your favorite offer.\n'
                  '2. Tap on an offer to view its full details, including terms and conditions.\n'
                  '3. Exchange your Centz coins to unlock the voucher instantly — no additional steps required.\n'
                  '4. Present the voucher code at the store checkout to enjoy your discount or reward.',
              style: TextStyle(
                  color: ColorHelper.greyIcon2Color,
                  fontSize: FontHelper.size_12,
                  fontWeight: FontHelper.medium,
                  height: DimensHelper.dimens_2
              ),
            ),
            const SizedBox(height: DimensHelper.dimens_30),
            checkInButton(context: context, data: data, offerTag: offerTag)
          ],
        ),
      ),
    ],
  );
}


Widget checkInButton({
  required BuildContext context,
  Items? data,
  required bool offerTag,
}) {
  return MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => WalletBalanceCubit()),
      BlocProvider(create: (_) => BuyStoreOffersCubit()),
    ],
    child: BlocBuilder<BuyStoreOffersCubit, BuyStoreOffersState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(DimensHelper.dimens_20),
          child: CommonButton(
            onPress: () {
              context.read<WalletBalanceCubit>().getWalletBalanceData();
              final walletState = context.read<WalletBalanceCubit>().state;
              if (walletState is WalletBalanceLoaded) {
                final balance = double.tryParse(walletState.walletBalanceModel.data?.balance?.toString() ?? '0') ?? 0.0;
                if (balance < 1) {
                  toastMessage("Insufficient wallet balance please try again later.");
                  return;
                }
                if (offerTag) {
                  context.read<BuyStoreOffersCubit>().buyStoreOffer(
                    context,
                    data?.sId ?? '',
                    '',
                  );
                }
                else {
                  regionAlertDialog(
                    context,
                    sid: data?.sId ?? '',
                    regionName: data?.regionName ?? '',
                    brandList: data?.brandList ?? [],
                  );
                }
              }
              // else {
              //   toastMessage('Wallet balance not available. Please try again.');
              // }
            },
            child: state is BuyStoreOffersLoading
                ? loadingButton()
                : arrowButtonRow(
              title: AppString.redeemIn,
              titleColor: ColorHelper.whiteColor,
              leftIconColor: Colors.transparent,
              rightIconColor: ColorHelper.secondaryColor,
            ),
          ),
        );
      },
    ),
  );
}

