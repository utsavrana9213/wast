import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

walletBalance({callbackFunction}) {
  return BlocBuilder<WalletBalanceCubit, WalletBalanceState>(
    builder: (context, state) {
      if (state is WalletBalanceLoading) {return testShimmer();}
      else if (state is WalletBalanceError) {
        return const Text("Error loading wallet");
      }
      else if (state is WalletBalanceLoaded) {
        var balance = state.walletBalanceModel.data?.balance.toString() ?? "0";
        StorageHelper().setWalletBalance(balance);
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildBalanceText('$balance\t'),
            _buildAssetImage(),
            buildRefreshButton(onTap: callbackFunction),
          ],
        );
      }
      return const SizedBox();
    },
  );
}

Widget _buildBalanceText(balance) {
  return Text(
    '$balance',
    style: const TextStyle(
      fontSize: FontHelper.size_26,
      color: ColorHelper.primaryColor,
      fontWeight: FontHelper.bold,
    ),
  );
}

Widget _buildAssetImage() {
  return customAssetImage(
    imgName: AppImages.coinIcon,
    height: DimensHelper.dimens_30,
  );
}

Widget buildRefreshButton({onTap}) {
  return GestureDetector(
    onTap: onTap ?? () {},
    child: Tooltip(
      message: "Refresh balance",
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: ColorHelper.greyIcon2Color),
          shape: BoxShape.circle,
        ),
        padding: const EdgeInsets.all(DimensHelper.dimens_2),
        margin: const EdgeInsets.only(left: DimensHelper.dimens_6),
        child: const Icon(Icons.refresh),
      ),
    ),
  );
}


Widget testShimmer(){
  return Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          '0.0',
          style:  TextStyle(
            fontSize: FontHelper.size_26,
            color: ColorHelper.primaryColor,
            fontWeight: FontHelper.bold,
          ),
        ),
        const SizedBox(width: DimensHelper.dimens_10),
        customAssetImage(
          imgName: AppImages.coinIcon,
          height: DimensHelper.dimens_30,
        ),
      ],
    ),
  );
}