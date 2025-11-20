import 'package:centavizers/models/distributed_reward_model.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class LocationDiscountsCard extends StatefulWidget {
  const LocationDiscountsCard({super.key});

  @override
  State<LocationDiscountsCard> createState() => _LocationDiscountsCardState();
}

class _LocationDiscountsCardState extends State<LocationDiscountsCard> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<DistributedRewardsCubit>().getDistributedRewardsData(type: "discount");
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DistributedRewardsCubit, DistributedRewardsState>(
      buildWhen: (previous, current) => current is! DistributedRewardsInitial,
      builder: (context, state) {
        if(state is RewardsLoading)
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
          final dataList = state.distributedRewardModel.data?? [];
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
                    child:  Stack(
                      children: [
                        _buildCardContainer(context, dataList[index]),
                        _buildDiscountsImage(context, dataList[index],  index),
                        // _buildStatusChip(status : dataList[index].status?.toString()??""),
                      ],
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

  Widget _buildCardContainer(BuildContext context, DistributedData? data) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: 8.0,
        horizontal: context.globalSize.width / DimensHelper.dimens_10,
      ),
      padding: EdgeInsets.fromLTRB(
        context.globalSize.width / DimensHelper.dimens_8,
        context.globalSize.height / DimensHelper.dimens_80,
        context.globalSize.width / DimensHelper.dimens_20,
        context.globalSize.height / DimensHelper.dimens_80,
      ),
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
      child:_buildTextContent(context: context, dataValue: data),
    );
  }

  Widget _buildTextContent({context, DistributedData? dataValue}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       const Text(
          // dataValue?.discountBrands.isNotEmpty
          // ? dataValue?.discountBrands.toString() ??''
          //     :
          "Discount Coupon" ,
          maxLines: 2,
          style: TextStyle(
            fontSize: FontHelper.size_16,
            color: ColorHelper.black,
            // dataValue?.status?.toString() != "issued"
            //     ? ColorHelper.blackColor.withOpacity(0.4)
            //     : ColorHelper.black,
            fontWeight: FontHelper.bold,
          ),
        ),
        Text(
      "Get \$ ${dataValue?.discountAmmount.toString()??""}",    // discounts.subtitle,
      // "${dataValue?.discountPercentage.toString()??""} % OFF",    // discounts.subtitle,
          style: const TextStyle(
            fontSize: FontHelper.size_12,
            color: ColorHelper.greyIcon2Color,
            // color: dataValue?.status?.toString() != "issued"
            //     ? ColorHelper.blackColor.withOpacity(0.4)
            //     : ColorHelper.greyIcon2Color,
            fontWeight: FontHelper.regular,
          ),
        ),
        const SizedBox(height: DimensHelper.dimens_6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            GestureDetector(
              onTap:
              // dataValue?.status?.toString() != "issued"
              // ? null :
                  () {
                Navigator.pushNamed(context,RouteName.locationVoucher,
                    arguments: {
                  "title": dataValue?.name??"",
                  "benefit": "Get \$ ${dataValue?.discountAmmount.toString()??""}",
                  "link": dataValue?.voucherLink??"",
                  "status": dataValue?.status??"",
                  "createAt": dataValue?.createdAt??""
                });
                // Navigator.pushNamed(
                //     context,RouteName.commonWebView,
                //     arguments:{'url': dataValue?.voucherLink.toString()??"",'title':""});
                },
              child: Chip(
                side: const BorderSide(color: Colors.transparent),
                label: const Text( AppString.redeem,
                 // dataValue?.status?.toString() == "issued"
                 //     ? AppString.redeem
                 //  : AppString.redeemed,
                  style:   TextStyle(
                    color: ColorHelper.whiteColor,
                      fontSize: FontHelper.size_14,
                      fontWeight: FontHelper.bold),
                ),
                backgroundColor: ColorHelper.primaryColor,
                //   backgroundColor:dataValue?.status?.toString() == "issued"
                // ? ColorHelper.primaryColor
                // : ColorHelper.grey400,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DimensHelper.dimens_14)),
              ),
            ),
            Text(
              "Created : ${getDayLabel (dataValue?.createdAt??"")}",
              // "discounts.date",
              style: TextStyle(
                fontSize: FontHelper.size_10,
                color: dataValue?.status?.toString() != "issued"
                    ? ColorHelper.blackColor.withOpacity(0.4)
                    : ColorHelper.greyIcon2Color,
                fontWeight: FontHelper.regular,
              ),
            )
          ],
        ),
      ],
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

  Widget _buildStatusChip({status}) {
    return  Positioned(
      right: DimensHelper.dimens_55,
      top: DimensHelper.dimens_16,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal:  DimensHelper.dimens_12, vertical:  DimensHelper.dimens_4),
        decoration: BoxDecoration(
          color: status == "issued" ? ColorHelper.unusedColor : ColorHelper.chipsColor,
          borderRadius: BorderRadius.circular(DimensHelper.dimens_20),

        ),
        child: Text(status == "issued" ? AppString.unused : AppString.redeemed,
          style:  const TextStyle(
              color: ColorHelper.whiteColor,
              fontSize: FontHelper.size_12,
              fontWeight: FontHelper.bold),
        ),
      ),

      // Chip(
      //   side: const BorderSide(color: Colors.transparent),
      //   label: const Text(
      //     "Unused",
      //     style:  TextStyle(
      //         color: ColorHelper.whiteColor,
      //         fontSize: FontHelper.size_10,
      //         fontWeight: FontHelper.bold),
      //   ),
      //   backgroundColor: ColorHelper.primaryColor,
      //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DimensHelper.dimens_20)),
      // ),
    );
  }
}



String getDayLabel(String dateString) {
  DateTime dateTime = DateTime.parse(dateString);
  String formattedDate = "${dateTime.day.toString().padLeft(2, '0')} "
      "- ${dateTime.month.toString().padLeft(2, '0')} "
      "- ${dateTime.year}";
  return formattedDate;
}