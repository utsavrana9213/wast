import 'package:centavizers/cubits/wallet/show_login_coin/login_coin_state.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

// Widget showLoginCoins() {
//   return BlocBuilder<LoginCoinCubit, LoginCoinState>(
//     builder: (context, state) {
//       if (state is LoginCoinLoading) {
//         return commonBoxShimmer(
//           scrollDirection: Axis.vertical,
//           itemCount: 1,
//           gapPadding: const EdgeInsets.all(DimensHelper.dimens_0),
//         );
//       }
//         // return const CircularProgressIndicator();
//       if (state is LoginCoinError) return const Center(child: Text("Something went wrong!"));
//       if (state is LoginCoinLoaded) {
//         final dataList = state.loginCoinsModel?.data ?? [];
//         return dataList.isEmpty
//             ?  const SizedBox()
//             : SizedBox(
//               height: DimensHelper.dimens_80,
//               child:ListView.separated(
//                 shrinkWrap: true,
//                 physics: const BouncingScrollPhysics(),
//                 scrollDirection: Axis.horizontal,
//                 itemCount: dataList.length,
//                 separatorBuilder: (context, index) => const SizedBox(width: DimensHelper.dimens_14),
//                 itemBuilder: (context, index) {
//                   return buildRewardCard(
//                     sid: dataList[index].sId.toString()??"",
//                     title: AppString.dailyLogin ?? "",
//                     points: dataList[index].coins.toString() != "null"
//                         ? dataList[index].coins.toString() ?? ""
//                         : "0",
//                     status : dataList[index].status.toString()??"",
//                     action: AppString.collect ,
//                   );
//                 },
//               ),
//             );
//       }
//       return const SizedBox();
//     },
//   );
// }


class LoginCarousel extends StatefulWidget {
  const LoginCarousel({super.key});

  @override
  _LoginCarouselState createState() => _LoginCarouselState();
}

class _LoginCarouselState extends State<LoginCarousel> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCoinCubit, LoginCoinState>(
      builder: (context, state) {
        if (state is LoginCoinLoading) {
          return commonBoxShimmer(
            scrollDirection: Axis.vertical,
            itemCount: 1,
            gapPadding: const EdgeInsets.all(DimensHelper.dimens_0),
          );
          // return const Center(child: CircularProgressIndicator());
        } else if (state is LoginCoinLoaded) {
          final dataList = state.loginCoinsModel?.data ?? [];
          
          // Check if already claimed today using local storage
          final today = DateTime.now();
          final todayKey = "${today.year.toString().padLeft(4,'0')}-${today.month.toString().padLeft(2,'0')}-${today.day.toString().padLeft(2,'0')}";
          final lastClaimedDate = StorageHelper().getDailyLoginAutoClaimDate();
          final isClaimedToday = lastClaimedDate == todayKey;
          
          // If data is empty but user claimed today, show "Already Claimed" card
          if(dataList.length == 0) {
            if(isClaimedToday) {
              // Show card indicating today's reward was already claimed
              return Column(
                children: [
                  buildRewardCard(
                    context: context,
                    sid: "",
                    title: AppString.dailyLogin ?? "",
                    points: "Claimed",
                    status: "claimed",
                    action: "Claimed 😊",
                  ),
                ],
              );
            }
            return const SizedBox();
          }
          
          // Filter to show only today's reward (first item)
          final todayReward = dataList.isNotEmpty ? [dataList.first] : [];
          if(todayReward.isEmpty){return const SizedBox();}
          
          // Also check backend status
          final backendStatus = todayReward[0].status.toString().toLowerCase();
          final isClaimed = isClaimedToday || backendStatus == "claimed";
          
          debugPrint('DailyLoginCard: backendStatus="$backendStatus", isClaimedToday=$isClaimedToday, lastClaimedDate="$lastClaimedDate", todayKey="$todayKey"');
          
          return Column(
            children: [
              // Show single card without carousel
              buildRewardCard(
                context: context,
                sid: todayReward[0].sId.toString() ?? "",
                title: AppString.dailyLogin ?? "",
                points: todayReward[0].coins.toString() != "null"
                    ? todayReward[0].coins.toString() ?? ""
                    : "0",
                status: isClaimed ? "claimed" : todayReward[0].status.toString() ?? "",
                action: isClaimed ? "Claimed 😊" : AppString.collect,
              ),
              // Remove dots indicator since we're only showing one item
            ],
          );
        } else if (state is LoginCoinError) {
          return const Center(child: Text("Something went wrong!"));
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}



// Widget showLoginCoins() {
//   return SingleChildScrollView(
//     scrollDirection: Axis.horizontal,
//     child: BlocBuilder<LoginCoinCubit, LoginCoinState>(
//       builder: (context, state) {
//         if (state is LoginCoinLoading) {
//           return const CircularProgressIndicator();
//         } else if (state is LoginCoinError) {
//           return const Center(child: Text("Something went wrong!"));
//         }
//         else if (state is LoginCoinLoaded) {
//           return SizedBox(
//             height: DimensHelper.dimens_40,
//             child: ListView.separated(
//                 shrinkWrap: true,
//                 scrollDirection: Axis.horizontal,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: state.loginCoinsModel?.data?.length ?? 0,
//                 separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_14),
//                 itemBuilder: (context, index) {
//                   final dataList = state.loginCoinsModel?.data?[index];
//                   return  Container(
//                     width: double.maxFinite,
//                     // padding: const EdgeInsets.all(DimensHelper.dimens_12),
//                     // margin: const EdgeInsets.only(right: DimensHelper.dimens_12),
//
//                     // padding: const EdgeInsets.all(16),
//                     child: buildRewardCard(
//                       sid: dataList?.sId.toString()??"",
//                       title: AppString.dailyLogin ?? "",
//                       points: dataList?.coins.toString() != "null"
//                           ? dataList?.coins.toString() ?? ""
//                           : "0",
//                       status : dataList?.status.toString()??"",
//                       action: AppString.collect ,
//                     ),
//                     // Column(
//                     //   crossAxisAlignment: CrossAxisAlignment.start,
//                     //   children: [
//                     //     imageContainer(color: ColorHelper.primaryColor),
//                     //     const SizedBox(height: 10),
//                     //     Text(rewards?.coins.toString() ?? "",
//                     //         style: const TextStyle(
//                     //             fontSize: FontHelper.size_14,
//                     //             color: ColorHelper.blackColor,
//                     //             fontWeight: FontHelper.medium2)),
//                     //     Row(
//                     //       children: [
//                     //         Text(rewards?.coins.toString()??'', style: const TextStyle(
//                     //             fontSize: FontHelper.size_14,
//                     //             fontWeight: FontHelper.medium,
//                     //             height: 2,
//                     //             color: ColorHelper.greyIcon2Color)),
//                     //         // const SizedBox(width: DimensHelper.dimens_4),
//                     //         customAssetImage(imgName: AppImages.coinIcon,
//                     //             height: DimensHelper.dimens_20),
//                     //
//                     //       ],
//                     //     ),
//                     //   ],
//                     // ),
//                   );
//                 }
//             ),
//           );
//         }
//         return const SizedBox();
//       },
//     ),
//   );
// }

// Widget _buildHorizontalCard({RewardCoinsModel? data}) {
//   return ListView.separated(
//       shrinkWrap: true,
//       scrollDirection: Axis.horizontal,
//       itemCount: data?.data?.length?? 0,
//       separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_14),
//       itemBuilder: (context, index) {
//         final rewardsItem = data?.data?[index];
//         return Container(
//           width: 160,
//           padding: const EdgeInsets.all(DimensHelper.dimens_12),
//           margin: const EdgeInsets.only(right: DimensHelper.dimens_12),
//           decoration: BoxDecoration(
//             color: ColorHelper.secondaryChipColor,
//             borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
//             boxShadow: const [
//               BoxShadow(
//                 color: ColorHelper.secondaryGreyColor,
//                 spreadRadius: 1.0,
//                 blurRadius: 4.0,
//               ),
//             ],
//           ),
//           // padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               imageContainer(color: ColorHelper.primaryColor),
//               const SizedBox(height: 10),
//               Text(rewardsItem?.coins.toString() ?? "",
//                   style: const TextStyle(
//                       fontSize: FontHelper.size_14,
//                       color: ColorHelper.blackColor,
//                       fontWeight: FontHelper.medium2)),
//               Row(
//                 children: [
//                   Text(rewardsItem?.coins.toString()??'', style: const TextStyle(
//                       fontSize: FontHelper.size_14,
//                       fontWeight: FontHelper.medium,
//                       height: 2,
//                       color: ColorHelper.greyIcon2Color)),
//                   // const SizedBox(width: DimensHelper.dimens_4),
//                   customAssetImage(imgName: AppImages.coinIcon,
//                       height: DimensHelper.dimens_20),
//
//                 ],
//               ),
//             ],
//           ),
//         );
//       }
//   );
// }