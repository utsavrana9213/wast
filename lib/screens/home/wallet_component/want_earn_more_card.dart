import 'package:centavizers/models/wallet_model/base_on_reward_model.dart';
import 'package:centavizers/utils/globle_export_file.dart';

Widget buildHorizontalcollectCentz() {
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: BlocBuilder<WalletRewardsCubit, WalletRewardsState>(
      builder: (context, state) {
        if (state is WalletRewardsLoading) {
          return SizedBox(
            width: double.maxFinite,
            child: commonBoxShimmer(
              scrollDirection: Axis.horizontal,
              height: DimensHelper.dimens_100,
              itemCount: 4,
            ),
          );
          // return const CircularProgressIndicator();
        } else if (state is WalletRewardsError) {
          return const Center(child: Text("Something went wrong!"));
        }
        else if (state is WalletRewardsLoaded) {
          return Visibility(
            visible: state.walletRewardModel.data?.length != 0,
            child: SizedBox(
              height: 140,
              child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: state.walletRewardModel.data?.length ?? 0,
                  separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_14),
                  itemBuilder: (context, index) {
                    final rewards = state.walletRewardModel.data?[index];
                    return  _buildHorizontalCard(data: rewards);
                  }
              ),
            ),
          );
        }
        return const SizedBox();
      },
    ),
  );
}

Widget _buildHorizontalCard({BasedOnRewardData? data}) {
  return ListView.separated(
      shrinkWrap: true,
      scrollDirection: Axis.horizontal,
      itemCount: data?.rewards?.length?? 0,
      separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_14),
      itemBuilder: (context, index) {
        final rewardsItem = data?.rewards?[index];
        return Container(
          width: 160,
          padding: const EdgeInsets.all(DimensHelper.dimens_12),
          margin: const EdgeInsets.only(right: DimensHelper.dimens_12),
          decoration: BoxDecoration(
            color: ColorHelper.secondaryChipColor,
            borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
            boxShadow: const [
              BoxShadow(
                color: ColorHelper.secondaryGreyColor,
                spreadRadius: 1.0,
                blurRadius: 4.0,
              ),
            ],
          ),
          // padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              imageContainer(color: ColorHelper.primaryColor),
              const SizedBox(height: 10),
              Text(data?.title.toString() ?? "",
                  style: const TextStyle(
                      fontSize: FontHelper.size_14,
                      color: ColorHelper.blackColor,
                      fontWeight: FontHelper.medium2)),
              Row(
                children: [
                  Text(rewardsItem?.coins.toString()??'', style: const TextStyle(
                      fontSize: FontHelper.size_14,
                      fontWeight: FontHelper.medium,
                      height: 2,
                      color: ColorHelper.greyIcon2Color)),
                  // const SizedBox(width: DimensHelper.dimens_4),
                  customAssetImage(imgName: AppImages.coinIcon,
                      height: DimensHelper.dimens_20),

                ],
              ),
            ],
          ),
        );
      }
  );
}