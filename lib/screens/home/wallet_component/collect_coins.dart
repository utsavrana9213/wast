import 'package:centavizers/components/congrass_bottom_sheet.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

Widget buildRewardCard({
    context,
  required String title,
  required String points,
  required String status,
  required String action,
  required String sid,
}) {

  return Container(
    width: 400,
    padding: const EdgeInsets.all(DimensHelper.dimens_12),
    margin: const EdgeInsets.all(DimensHelper.dimens_2),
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
    child: Row(
      children: [
        title == "Refer a friend"
            ? imageContainer(imgName: AppImages.customersIcon)
            : imageContainer(),
        const SizedBox(width: DimensHelper.dimens_20),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.visible,
                style: const TextStyle(
                  fontSize: FontHelper.size_14,
                  color: ColorHelper.blackColor,
                  fontWeight: FontHelper.medium2,
                ),
              ),
                const SizedBox(height: DimensHelper.dimens_4,),
                Row(
                  children: [
                    Text(
                      points,
                      style: const TextStyle(
                        fontSize: FontHelper.size_14,
                        fontWeight: FontHelper.medium,
                        color: ColorHelper.greyIcon2Color,
                      ),
                    ),
                    const SizedBox(width: 4),
                    customAssetImage(
                      imgName: AppImages.coinIcon,
                      height: DimensHelper.dimens_20,
                    ),
                  ],
                ),
              ],
            ),
        ),
        const SizedBox(width: DimensHelper.dimens_10),
        title == AppString.dailyLogin
            ? collectLoginCoins(sid: sid, action: action, status: status, coins: points)
            : title == AppString.referToFriend
            ? inviteFriend(context: context, sid: sid, action: action, status: status, coins: points)
            : collectCoins(sid: sid, action: action, status: status, coins: points),
      ],
    ),
  );
}






// Widget buildRewardCard({context, required String title, required String points, required String status, required String action, required String sid}) {
//   return Container(
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
//       boxShadow: const [
//         BoxShadow(
//           color: ColorHelper.secondaryGreyColor,
//           spreadRadius: 1.0,
//           blurRadius: 4.0,
//         ),
//       ],
//     ),
//     // padding: const EdgeInsets.all(DimensHelper.dimens_12),
//     margin: const EdgeInsets.all(DimensHelper.dimens_2),
//     child: ListTile(
//       contentPadding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_12),
//       // dense: true,
//       leading:  title ==  "Refer a friend" ?
//       imageContainer(imgName: AppImages.customersIcon)
//           : imageContainer(),
//       title:  Text(title,
//           style: const TextStyle(
//               fontSize: FontHelper.size_14,
//               color: ColorHelper.blackColor,
//               fontWeight: FontHelper.medium2)),
//       subtitle: Row(
//         children: [
//           Text(points, style:  const TextStyle(
//               fontSize: FontHelper.size_14,
//               fontWeight: FontHelper.medium,
//               height: 2,
//               color: ColorHelper.greyIcon2Color)),
//           const SizedBox(width: DimensHelper.dimens_4),
//           customAssetImage(
//               imgName: AppImages.coinIcon,
//               height: DimensHelper.dimens_20),
//         ],
//       ),
//       trailing:
//       title == AppString.dailyLogin ?
//       collectLoginCoins(sid: sid,action: action, status: status, coins: points)
//       : title == AppString.referToFriend  ?
//       inviteFriend(context:context, sid: sid,action: action, status: status, coins: points)
//       : collectCoins(sid: sid,action: action, status: status, coins: points),
//
//     ),
//   );
// }


Widget collectLoginCoins({String? sid, action, status, coins}) {
  return BlocConsumer<CollectLoginCoinCubit, CollectLoginCoinState>(
      listener: (context, state) {
        if(state is CollectLoginCoinLoaded){
          WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            context.read<LoginCoinCubit>().getLoginCoinData();
            context.read<WalletBalanceCubit>().getWalletBalanceData();
          });
        }
        else if (state is CollectLoginCoinError) {
          // toastMessage(AppString.somethingWentWrong);
        }

      },
      builder: (context, state) {
        return state is CollectLoginCoinLoading
            ? const CircularProgressIndicator()
            : GestureDetector(
          onTap:  status == "claimed" ? null : (){
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (_) => BlocProvider.value(
            value: context.read<CollectLoginCoinCubit>(),
            child: CongrassBottomSheet(daily: "1", sId: sid, coins: coins)),
            );
          },
          child: Chip(
            side: const BorderSide(color: Colors.transparent),
            label:  Text(action,
              style: const TextStyle(
                  color: ColorHelper.whiteColor,
                  fontSize: FontHelper.size_12,
                  fontWeight: FontHelper.bold),
            ),
            backgroundColor: status == "claimed" ? ColorHelper.grey400 : ColorHelper.primaryColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DimensHelper.dimens_12)),
          ),
        );
        // }
        // return const SizedBox();
      }
  );
}


Widget collectCoins({String? sid, action, status, coins}) {
  return BlocProvider(
    create: (_) => CollectCoinCubit(),
    child: BlocConsumer<CollectCoinCubit, CollectCoinState>(
        listener: (context, state) {
          Navigator.pop(context);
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
          return state is CollectCoinLoading
              ? const CircularProgressIndicator()
              : GestureDetector(
            onTap:  status == "claimed" ? null : (){
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => CongrassBottomSheet(sId: sid, coins: coins),
              );
            },
            child: Chip(
              side: const BorderSide(color: Colors.transparent),
              label:  Text(action,
                style: const TextStyle(
                    color: ColorHelper.whiteColor,
                    fontSize: FontHelper.size_12,
                    fontWeight: FontHelper.bold),
              ),
              backgroundColor: status == "claimed" ? ColorHelper.grey400 : ColorHelper.primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DimensHelper.dimens_12)),
            ),
          );
          // }
          // return const SizedBox();
        }
    ),
  );
}


Widget inviteFriend({context, String? sid, action, status, coins}) {
  // var sIDs = sid.toString().contains("") ? "101" : sid??"";
  String appLink = Platform.isIOS
      ? 'https://apps.apple.com/us/app/centavizer/id6743423856'
      : 'https://play.google.com/store/apps/details?id=com.centavizers';

  return GestureDetector(
    onTap:(){
      shareCommanWidget(
        context: context,
        shareText: "Check out centavizer app: $appLink",
        // shareText: "${ApiConstant.deepLinkBaseUri}/wallet/${sIDs ?? ""}",
        // shareText: "${ApiConstant.deepLinkBaseUri}/wallet?id=${sid ?? ""}",
        subject: 'invite your friend.',
      );
    },
    child: Chip(
      side: const BorderSide(color: Colors.transparent),
      label:  Text(action,
        style: const TextStyle(
            color: ColorHelper.whiteColor,
            fontSize: FontHelper.size_12,
            fontWeight: FontHelper.bold),
      ),
      backgroundColor: ColorHelper.primaryColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DimensHelper.dimens_12)),
    ),
  );
}










// shareCommanWidget(
//                 context: context,
//                 shareText: "www.centavizer.com/challenge?id=${widget.sId ?? ""}",
//                 subject: 'Join me in the Miles To Go Challenge!',
//               ),
