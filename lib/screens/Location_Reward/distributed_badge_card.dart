import 'package:centavizers/models/distributed_reward_model.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class LocationBadgeCard extends StatefulWidget {
  const LocationBadgeCard({super.key});

  @override
  State<LocationBadgeCard> createState() => _LocationBadgeCardState();
}

class _LocationBadgeCardState extends State<LocationBadgeCard> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<DistributedRewardsCubit>().getDistributedRewardsData(type: "badge");
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DistributedRewardsCubit, DistributedRewardsState>(
      buildWhen: (previous, current) => current is! DistributedRewardsInitial,
      builder: (context, state) {
        if(state is DistributedRewardsLoading)
        {
          return commonBoxShimmer(
            scrollDirection: Axis.vertical,
            gapPadding: const EdgeInsets.all(DimensHelper.dimens_8),
            padding: const EdgeInsets.all(DimensHelper.dimens_20),
          );
        }
        else if (state is DistributedRewardsError)
        {return const Center(child: Text("An error occurred while fetching data."));}
        else if (state is DistributedRewardsLoaded)
        {
          final  dataList = state.distributedRewardModel.data ?? [];
          return dataList.length == 0 ?
          const Center(
              child: Text(AppString.noDataFound,
                  style: TextStyle(
                    color: ColorHelper.primaryColor,
                    fontSize: FontHelper.size_16,
                    fontWeight: FontHelper.bold,
                  ))) :
          AnimationLimiter(
            child: ListView.separated(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemCount: dataList.length,
              separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_14),
              itemBuilder: (context, index) {
                return AnimationConfiguration.staggeredList(
                  position: index,
                  duration: const Duration(milliseconds: 500),
                  child: SlideAnimation(
                    verticalOffset: 50.0,
                    child: FadeInAnimation(
                      child: _buildCardContainer(context, dataList[index]),
                      // child:Stack(
                        // children: [
                          // _buildCardContainer(context, dataList[index]),
                          // // dataList[index].badgeImage.toString().isEmpty?
                          // // _buildDiscountsImage(context, dataList[index],  index)
                          //  _buildBadgeImage(context, dataList[index]),
                          // // _buildStatusChip(),
                        // ],
                      // ),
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

  Widget _buildCardContainer(BuildContext context,  DistributedData? data) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: 8.0,
        horizontal: context.globalSize.width / DimensHelper.dimens_20,
        // horizontal: context.globalSize.width / DimensHelper.dimens_10,
      ),
      // padding: EdgeInsets.fromLTRB(
      //   context.globalSize.width / DimensHelper.dimens_8,
      //   context.globalSize.height / DimensHelper.dimens_40,
      //   context.globalSize.width / DimensHelper.dimens_20,
      //   context.globalSize.height / DimensHelper.dimens_40,
      // ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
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
          customNetworkImage(
            bgColor: Colors.transparent,
            height: context.globalSize.height / DimensHelper.dimens_10,
            width: context.globalSize.width / DimensHelper.dimens_6,
            fit: BoxFit.contain,
            loadingWidget: imageLoadingEffect(),
            imgUrl: '${data?.badgeImage??""}',
          ),
          const SizedBox(width: DimensHelper.dimens_16),
         _buildTextContent(dataValue: data),
          const SizedBox(width: DimensHelper.dimens_16),
          // _buildProgressAndDateColumn(dataValue: data),
        ],
      ),
    );
  }

  Widget _buildTextContent({DistributedData? dataValue}) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            dataValue?.badgeTitle.toString()??"",
            maxLines: 2,
            style:const  TextStyle(
              fontSize: FontHelper.size_16,
              color:
              // dataValue?.status?.toString() != "issued"
              //     ? ColorHelper.blackColor.withOpacity(0.2)
              //     :
              ColorHelper.black,
              fontWeight: FontHelper.bold,
            ),
          ),
          Text(
            dataValue?.badgeTitle.toString()??"",
            maxLines: 2,
            style: const TextStyle(
              fontSize: FontHelper.size_12,
              color:
              // dataValue?.status?.toString() != "issued"
              //     ? ColorHelper.blackColor.withOpacity(0.2)
              //     :
              ColorHelper.greyIcon2Color,
              fontWeight: FontHelper.regular,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadgeImage(BuildContext context,DistributedData? data) {
    return Positioned(
      left: DimensHelper.dimens_12,
      top: 0.0,
      bottom: 0.0,
      child: customNetworkImage(
          bgColor: Colors.white,
          height: context.globalSize.height / DimensHelper.dimens_20,
          width: context.globalSize.width / DimensHelper.dimens_8,
          fit: BoxFit.contain,
          imgUrl: '${data?.badgeImage??""}',
          // imgUrl: "$baseUrl${reward?.badgeImage??""}"
      ),
      // Image.asset(
      //   AppImages.tempBadge,
      //   width: context.globalSize.height / DimensHelper.dimens_8,
      // ),
    );
  }

  Widget _buildDiscountsImage(BuildContext context, DistributedData? data, inx) {
    return Positioned(
      left: DimensHelper.dimens_14,
      top: 0.0,
      bottom: 0.0,
      child: CircleAvatar(
        radius: DimensHelper.dimens_30,
        backgroundColor: ColorHelper.secondaryChipColor.withOpacity(0.5),
        child:
        // Text(data?.discountOnProduct.toString().substring(0,1).toUpperCase()??"",
        // style: const  TextStyle(
        //     color: ColorHelper.primaryColor,
        //     fontSize: FontHelper.size_20,
        //     fontWeight: FontHelper.bold),
        // ),
        Text('${inx+1}',
          style: const TextStyle(
            color: ColorHelper.primaryColor,
            fontSize: FontHelper.size_20,
            fontWeight: FontHelper.bold,
          ),
        ),


        // Image.asset(
        //   AppImages.appleIcon,
        //   width: context.globalSize.height / DimensHelper.dimens_30,
        // ),
      ),
    );
  }

}
