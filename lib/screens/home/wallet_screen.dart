import 'package:centavizers/screens/home/wallet_component/show_login_coin.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import '../../cubits/Stores/store_cubit.dart';
import 'wallet_component/store_offers.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {


  @override
  void initState() {
    _onPageApi();
    super.initState();
  }


  _onPageApi() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<WalletBalanceCubit>().getWalletBalanceData();
      context.read<LoginCoinCubit>().getLoginCoinData();
      context.read<WalletRewardsCubit>().getWalletRewardsData();
      context.read<NearByRewardCubit>().getNearByRewardData();
      context.read<StoreCubit>().getStoreListing();
      context.read<RefRewardCubit>().getRefRewardData();
    });
  }

  void _navigateToFullScreenMap(BuildContext context) {
    Navigator.pushNamed(context, RouteName.rewardsMap);
  }



  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async{
        Navigator.pushReplacementNamed(context, RouteName.bottomBarTabs);
        return false;
      },
      child: GestureDetector(
        onHorizontalDragEnd: (details) {
          if (Platform.isIOS) {
            if (details.primaryVelocity != null && details.primaryVelocity! > 200) {
              Navigator.pushReplacementNamed(context, RouteName.bottomBarTabs);
            }
          }
        },
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: ColorHelper.whiteColor,
            leading: BackButtonWidget(
              onPress: () {
                Navigator.pushNamedAndRemoveUntil(context, RouteName.bottomBarTabs, (route) => false);
              },
            ),
          ),
          body: RefreshIndicator(
            onRefresh: ()  async => _onPageApi(),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20),
              child: Column(
                children: [
                  Column(
                    children: [
                      walletBalance(callbackFunction: (){
                          context.read<WalletBalanceCubit>().getWalletBalanceData();
                      }),
                      const SizedBox(height: DimensHelper.dimens_4),
                      const Text(AppString.currentBalance,
                        style: TextStyle(
                            fontSize: FontHelper.size_14,
                            color: ColorHelper.greyIcon2Color,
                            fontWeight: FontHelper.regular),
                      ),
                      const SizedBox(height: 10),
                      const Text(AppString.currentBalanceDes,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: FontHelper.size_14,
                              color: ColorHelper.greyIcon2Color,
                              fontWeight: FontHelper.regular)
                      ),
                    ],
                  ),

                  const SizedBox(height: DimensHelper.dimens_20),
                  currentLocation(),
                  const SizedBox(height: DimensHelper.dimens_20),
                  context.read<LoginCoinCubit>().dataCount == 0 ? const SizedBox() :
                  buildSectionTitle(context, AppString.collectCent, seemore: false),
                  context.read<LoginCoinCubit>().dataCount == 0 ? const SizedBox() :
                  const SizedBox(height: DimensHelper.dimens_10),
                  const LoginCarousel(),
                  const SizedBox(height: DimensHelper.dimens_20),
                  buildSectionTitle(
                    context, 
                    AppString.nearbyRewards,
                    seemore: false,
                    showMap: true,
                    onMapTap: () => _navigateToFullScreenMap(context),
                  ),
                  const SizedBox(height: DimensHelper.dimens_10),
                  const NearRewardCarousel(),
                  const SizedBox(height: DimensHelper.dimens_20),
                  // buildSectionTitle(context, AppString.storeOffers,seemore: true),
                  // const SizedBox(height: DimensHelper.dimens_10),
                  //  storeOffersCards(),
                  // const SizedBox(height: DimensHelper.dimens_20),
                  buildSectionTitle(context, AppString.referToFriend,seemore: false),
                  const SizedBox(height: DimensHelper.dimens_10),


                  buildRewardCard(
                      sid: '',
                      context: context,
                      title: "Refer a friend",
                      points: context.watch<RefRewardCubit>().rewardCoin ?? "0",
                      action:  "INVITE",
                      status: ""
                  ),
                  const SizedBox(height: DimensHelper.dimens_20),
                  _buildListTile('Transaction history', () => Navigator.pushNamed(context, RouteName.transactionHistory)),
                  _buildListTile('About Centz Coins', () =>
                      Navigator.pushNamed(context, RouteName.aboutCentzCoins,
                          arguments: {"title": AppString.aboutCentCoins, "content": "centzCoin"})),


                  // Navigator.pushNamed(context, RouteName.aboutCentzCoins,
                  // arguments: {"title" : AppString.aboutCentCoins,  "content": ""})),

                  const SizedBox(height: DimensHelper.dimens_80),
                ],
              ),
            ),
          ),
        ),
      )
    );
  }

}










Widget _buildListTile(String title, onTap) {
  return ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_10),
    dense: true,
    title: Text(
        title,
        style: const TextStyle(
            fontSize: FontHelper.size_16,
            color: ColorHelper.blackColor,
            fontWeight: FontHelper.bold)
    ),
    trailing: const Icon(Icons.arrow_forward, color: ColorHelper.blackColor),
    onTap: onTap,
  );
}


Widget imageContainer({color, imgName, height, width }) {
  return Container(
      padding: const EdgeInsets.all(DimensHelper.dimens_10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(DimensHelper.dimens_10)),
        color: color ?? ColorHelper.secondaryChipColor,
      ),
      child: Image.asset(
        imgName ?? AppImages.trophyIcon,
        height: height ?? DimensHelper.dimens_26,
        width: width ?? DimensHelper.dimens_26,
        fit: BoxFit.cover,
      )
  );
}


