import 'package:centavizers/utils/globle_export_file.dart';

class CoinsCard extends StatelessWidget {
  const CoinsCard({super.key});

  @override
  Widget build(BuildContext context) {

   // return BlocSelector<RewardsCubit, RewardsState, List<RewardModel>>(
   //    selector: (state) => state is RewardsLoaded ? state.rewardModel.data ?? [] : [],
   //    builder: (context, dataList) {
   //      if (dataList.isEmpty) {
   //        return const Center(
   //          child: Text("No data found",
   //              style: TextStyle(
   //                color: ColorHelper.primaryColor,
   //                fontSize: FontHelper.size_16,
   //                fontWeight: FontHelper.bold,
   //              )
   //          ),
   //        );
   //      }
   //
   //      return AnimatedListView(
   //        itemCount: dataList.length,
   //        itemBuilder: (context, index) {
   //          print("dataList.length====>${dataList[index].data?[index].coins}");
   //          return buildRewardCard(
   //            title: dataList[index].data?[index].coins.toString() ?? "",
   //            points: dataList[index].coins?.toString() ?? "0",
   //            action: 'COLLECT',
   //          );
   //        },
   //      );
   //    },
   //  );

    return BlocBuilder<RewardsCubit, RewardsState>(
      buildWhen: (previous, current) => current is! RewardsInitial,
      builder: (context, state) {
        if (state is RewardsLoading) {
          return commonBoxShimmer(
            scrollDirection: Axis.vertical,
            gapPadding: const EdgeInsets.all(DimensHelper.dimens_8),
            padding: const EdgeInsets.all(DimensHelper.dimens_20),
          );
        }
        else if (state is RewardsError) {
          return const Center(child: Text("An error occurred while fetching data."));
        }
        else if (state is RewardsLoaded) {
          final dataList = state.rewardModel.data ?? [];
          return dataList.isEmpty
              ? const Center(
              child: Text(AppString.noDataFound,
                  style: TextStyle(
                    color: ColorHelper.primaryColor,
                    fontSize: FontHelper.size_16,
                    fontWeight: FontHelper.bold,
                  )))
              : AnimationLimiter(
            child: ListView.separated(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(
                left: DimensHelper.dimens_20,
                right: DimensHelper.dimens_20,
                bottom: DimensHelper.dimens_20,
              ),
              itemCount: dataList.length,
              separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_14),
              itemBuilder: (context, index) {
                return AnimationConfiguration.staggeredList(
                  position: index,
                  duration: const Duration(milliseconds: 500),
                  child: SlideAnimation(
                    verticalOffset: 50.0,
                    child: FadeInAnimation(
                      child: buildRewardCard(
                          sid: dataList[index].sId??"",
                        title: dataList[index].challengeId?.title.toString() ?? "winning coins",
                        points: dataList[index].coins.toString() != "null"
                            ? dataList[index].coins.toString() ?? ""
                            : "0",
                        status : dataList[index].status ??'',
                        action: dataList[index].status == "claimed" ? AppString.collected : AppString.collect,
                      ),
                    ),
                  ),
                );
              },
            ),
          );

        }
        return const SizedBox();
      },
    );
  }
}
