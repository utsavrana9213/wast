import 'package:centavizers/cubits/Stores/store_cubit.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class StoreListing extends StatefulWidget {
  const StoreListing({super.key});

  @override
  State<StoreListing> createState() => _StoreListingState();
}

class _StoreListingState extends State<StoreListing> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<WalletBalanceCubit>().getWalletBalanceData();
      context.read<StoreCubit>().getStoreListing();
    });
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text(AppString.store, style: TextStyle(color: ColorHelper.primaryColor, fontSize: FontHelper.size_22, fontWeight: FontHelper.bold)),
          leading: const BackButtonWidget()
      ),
      body: ListView(
        padding: const EdgeInsets.all(DimensHelper.dimens_20),
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const SectionHeader(title: AppString.offer),

          const SizedBox(height: DimensHelper.dimens_16),

          _buildListViewCard(),

          const SizedBox(height: DimensHelper.dimens_16),


          const SectionHeader(title: AppString.vouchers),

          const SizedBox(height: DimensHelper.dimens_16),

          _buildVoucherListViewCard(),

        ],
      ),
    );
  }

  //-----offer cards-----

  Widget _buildListViewCard() {
    return BlocBuilder<StoreCubit, StoreState>(
      buildWhen: (previous, current) => current is! StoreInitial,
      builder: (context, state) {
        if (state is StoreLoading) {
          return commonBoxShimmer(
            scrollDirection: Axis.horizontal,
            itemCount: 6,
            height: 16.h,
            gapPadding: const EdgeInsets.all(DimensHelper.dimens_0),
          );
        } else if (state is StoreError) {
          return const Center(
            child: Text(
              AppString.noDataFound,
              style: TextStyle(
                color: ColorHelper.primaryColor,
                fontSize: FontHelper.size_16,
                fontWeight: FontHelper.bold,
              ),
            ),
          );
        } else if (state is StoreLoaded) {
          final items = state.storeListingModel?.data?.offer?.items ?? [];

          if (items.isEmpty) {
            return const Center(
            child: Text(
              AppString.noDataFound,
              style: TextStyle(
                color: ColorHelper.primaryColor,
                fontSize: FontHelper.size_16,
                fontWeight: FontHelper.bold,
              ),
            ),
          );
          }

          return SizedBox(
            height: 28.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 2.w),
              itemCount: items.length,
              separatorBuilder: (_, __) => SizedBox(width: 4.w),
              itemBuilder: (context, index) {
                final data = items[index];
                if (data == null) return const SizedBox();

                String formattedDate = '';
                try {
                  final expiry = DateTime.parse(data.expiryDate ?? '');
                  formattedDate = DateFormat('MMM d, yyyy').format(expiry);
                } catch (_) {}

                return RepaintBoundary(
                  child: Container(
                    width: 50.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
                      border: Border.all(color: ColorHelper.grey300),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
                      onTap: () {Navigator.pushNamed(
                        context,
                        RouteName.storeDetails,
                        arguments: {
                          'data': data,
                          'offerTag': true,
                        },
                      );
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [

                              buildImage(imgUrl:  data.image ?? ''),

                              Positioned(
                                bottom: DimensHelper.dimens_8,
                                right: DimensHelper.dimens_10,
                                child: Text(
                                  '${data.discountPercentage ?? 0}% OFF',
                                  style: const TextStyle(
                                    color: ColorHelper.whiteColor,
                                    fontSize: FontHelper.size_16,
                                    fontWeight: FontHelper.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.all(DimensHelper.dimens_8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ProductTitle(data.name ?? ''),
                                  const SizedBox(height: DimensHelper.dimens_6),
                                  if (formattedDate.isNotEmpty)
                                    ValidityText('Valid till: $formattedDate'),
                                  const SizedBox(height: DimensHelper.dimens_6),
                                  RedemptionText('Redeem for ${data.discountAmount ?? "0"} centz'),
                                ],
                              ),
                            ),
                          ),
                        ],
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

  //-----voucher cards-----
  Widget _buildVoucherListViewCard() {
    return BlocBuilder<StoreCubit, StoreState>(
      buildWhen: (previous, current) => current is! StoreInitial,
      builder: (context, state) {
        if (state is StoreLoading) {
          return commonBoxShimmer(
            scrollDirection: Axis.horizontal,
            itemCount: 6,
            height: 16.h,
            gapPadding: const EdgeInsets.all(DimensHelper.dimens_0),
          );
        } else if (state is StoreError) {
          return const Center(
            child: Text(
              AppString.noDataFound,
              style: TextStyle(
                color: ColorHelper.primaryColor,
                fontSize: FontHelper.size_16,
                fontWeight: FontHelper.bold,
              ),
            ),
          );
        } else if (state is StoreLoaded) {
          final items = state.storeListingModel?.data?.voucher?.items ?? [];
          if (items.isEmpty) {
            return const Center(
              child: Text(
                AppString.noDataFound,
                style: TextStyle(
                  color: ColorHelper.primaryColor,
                  fontSize: FontHelper.size_16,
                  fontWeight: FontHelper.bold,
                ),
              ),
            );
          }
          return SizedBox(
            height: 28.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 2.w),
              itemCount: items.length,
              separatorBuilder: (_, __) => SizedBox(width: 4.w),
              itemBuilder: (context, index) {
                final data = items[index];
                final formattedDate = DateFormat('MMM d, yyyy').format(
                  DateTime.parse(data.expiryDate ?? DateTime.now().toString()),
                );

                return RepaintBoundary(
                  child: Container(
                    width: 50.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
                      border: Border.all(color: ColorHelper.grey300),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
                      onTap: () => Navigator.pushNamed(
                        context,
                        RouteName.storeDetails,
                        arguments: {
                          'data': data,
                          'offerTag': false,
                        },
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [

                              buildImage(imgUrl:  data.image ?? ''),
                              Positioned(
                                bottom: DimensHelper.dimens_8,
                                right: DimensHelper.dimens_10,
                                child: Text(
                                  '${data?.discountAmount ?? 0} Cent\'s',
                                  style: const TextStyle(
                                    color: ColorHelper.whiteColor,
                                    fontSize: FontHelper.size_16,
                                    fontWeight: FontHelper.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.all(DimensHelper.dimens_8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ProductTitle(data?.name ?? ""),
                                  const SizedBox(height: DimensHelper.dimens_6),
                                  ValidityText('Valid till: $formattedDate'),
                                  const SizedBox(height: DimensHelper.dimens_6),
                                  RedemptionText('Redeem for ${data?.discountAmount ?? "0"} centz'),
                                ],
                              ),
                            ),
                          ),
                        ],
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


class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        color: ColorHelper.black,
        fontSize: FontHelper.size_16.sp,
        fontWeight: FontHelper.medium2,
      ),
    );
  }
}

class DiscountBadge extends StatelessWidget {
  final String text;

  const DiscountBadge(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: ColorHelper.whiteColor,
        fontSize: FontHelper.size_16.sp,
        fontWeight: FontHelper.bold,
      ),
    );
  }
}

class ProductTitle extends StatelessWidget {
  final String text;

  const ProductTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,
      style: TextStyle(
        color: ColorHelper.black,
        fontSize: FontHelper.size_16.sp,
        fontWeight: FontHelper.bold,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class ValidityText extends StatelessWidget {
  final String text;
  const ValidityText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        color: ColorHelper.greyIcon2Color,
        fontSize: FontHelper.size_12,
        fontWeight: FontHelper.medium2,
      ),
    );
  }
}

class RedemptionText extends StatelessWidget {
  final String text;
  const RedemptionText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Text(
        text,
        maxLines: 1,
        style: const TextStyle(
          color: ColorHelper.primaryColor,
          fontSize: FontHelper.size_14,
          fontWeight: FontHelper.medium2,
        ),
      ),
    );
  }
}



Widget buildImage({String? imgUrl, height}){
  return customNetworkImage(
    imgUrl: imgUrl ?? '',
    height: height?? 16.0.h,
    width: double.infinity,
    fit: BoxFit.cover,
    loadingWidget: Container(
      width: double.infinity,
      color: Colors.grey[300],
      child: const LoadingIndicator(
        indicatorType: Indicator.lineScale,
        colors: [ColorHelper.whiteColor],
        backgroundColor: ColorHelper.noColor,
        strokeWidth: DimensHelper.dimens_1,
      ),
    ),
  );
}
