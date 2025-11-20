import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../cubits/Stores/store_cubit.dart';
import '../../Rewards/store_listing_screen.dart';

Widget storeOffersCards() {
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
        return const SizedBox.shrink();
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
          height: 22.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 2.w,),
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
                  width: 40.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
                    border: Border.all(color: ColorHelper.grey300),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
                    onTap: () => Navigator.pushNamed(
                      context,
                      RouteName.storeDetails,
                      arguments: {'data': data, 'offerTag': true},
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [

                            buildImage(imgUrl:  data.image ?? '', height: 12.0.h),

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