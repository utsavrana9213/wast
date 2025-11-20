import 'package:centavizers/utils/globle_export_file.dart';

class LocationCoinsCard extends StatefulWidget {
  const LocationCoinsCard({super.key});

  @override
  State<LocationCoinsCard> createState() => _LocationCoinsCardState();
}

class _LocationCoinsCardState extends State<LocationCoinsCard> {

  @override
  void initState() {
    context.read<DistributedRewardsCubit>().getDistributedRewardsData(type: "coin");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<DistributedRewardsCubit, DistributedRewardsState>(
      buildWhen: (previous, current) => current is! DistributedRewardsInitial,
      builder: (context, state) {
        if (state is RewardsLoading) {
          return commonBoxShimmer(
            scrollDirection: Axis.vertical,
            gapPadding: const EdgeInsets.all(DimensHelper.dimens_8),
            padding: const EdgeInsets.all(DimensHelper.dimens_20),
          );
        }
        else if (state is DistributedRewardsError) {
          return const Center(child: Text("An error occurred while fetching data."));
        }
        else if (state is DistributedRewardsLoaded) {
          final dataList = state.distributedRewardModel.data ??[];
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
                        title: dataList[index].name.toString() ?? "",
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
