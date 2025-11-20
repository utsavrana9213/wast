import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import '../cubits/Stores/buy_store_offers_cubit.dart';
import '../cubits/wallet/drop_down_cubit/drop_down_cubit.dart';
import '../cubits/wallet/drop_down_cubit/drop_down_state.dart';
import '../models/wallet_model/store_listing_model.dart';


void regionAlertDialog(BuildContext context, {sid, regionName, required List<Brand> brandList}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => DropdownCubit(brandList)),
          BlocProvider(create: (_) => BuyStoreOffersCubit()),
        ],
        child: Builder(
          builder: (innerContext) {
            return Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
              backgroundColor: Colors.transparent,
              child: Stack(
                children: [
                  AlertDialog(
                    insetPadding: EdgeInsets.zero,
                    elevation: 0.0,
                    backgroundColor: ColorHelper.whiteColor,
                    title:  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(AppString.region, style: TextStyle(fontWeight: FontHelper.medium2, fontSize: FontHelper.size_16, height: DimensHelper.dimens_2)),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on,
                              size: DimensHelper.dimens_24,
                              color: ColorHelper.primaryColor,
                            ),
                            const SizedBox(width: DimensHelper.dimens_10),
                            Text(regionName ?? '',
                              style: const TextStyle(
                                fontWeight: FontHelper.medium,
                                fontSize: FontHelper.size_14,
                                decoration: TextDecoration.underline,
                                decorationStyle: TextDecorationStyle.wavy,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    content: MyDropdownPage(brandList: brandList),
                    actions: [
                      BlocBuilder<BuyStoreOffersCubit, BuyStoreOffersState>(
                        builder: (context, state) {
                          if(state is BuyStoreOffersLoading){
                            return const SizedBox(
                                width: double.maxFinite,
                                height: DimensHelper.dimens_3,
                                child: LinearProgressIndicator());
                          }
                          return  CommonButton(
                        onPress: ()  {
                          final selectedValue = innerContext.read<DropdownCubit>().state.selectedValue;
                           context.read<BuyStoreOffersCubit>().buyStoreOffer(innerContext, sid, selectedValue);
                            // Navigator.pop(context);
                        },
                        child: arrowButtonRow(
                          title: AppString.continues,
                          leftIconColor: Colors.transparent,
                          rightIconColor: ColorHelper.secondaryColor,
                        ),
                      );
                        },
                      ),
                    ],
                  ),
                  Align(
                    alignment: StorageHelper().getDeviceType() == "iOS"
                        ? const Alignment(0.65, -0.35)
                        : const Alignment(0.65, -0.30),
                    child: GestureDetector(
                      onTap: () => Navigator.pop(innerContext),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: ColorHelper.secondaryColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.close, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    },
  );
}



class MyDropdownPage extends StatelessWidget {
  List<Brand> brandList;
  MyDropdownPage({super.key, required this.brandList});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DropdownCubit(brandList),
      child: Builder(
        builder: (context) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_10),
            decoration: BoxDecoration(
              border: Border.all(color: ColorHelper.primaryColor),
              borderRadius: BorderRadius.circular(10.0),
              color: ColorHelper.whiteColor,
            ),
            child: BlocBuilder<DropdownCubit, DropdownState>(
              builder: (context, state) {
                return DropdownButton<String>(
                  underline: const SizedBox(),
                  elevation: 1,
                  borderRadius: BorderRadius.circular(10.0),
                  value: state.selectedValue,
                  iconEnabledColor: ColorHelper.primaryColor,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black, size: 22),
                  iconSize: 24,
                  items: brandList.map((items) {
                    return DropdownMenuItem<String>(
                      value: items.value,
                      child: Text(
                        items.label.toString() ?? '',
                        style: const TextStyle(color: ColorHelper.primaryColor),
                      ),
                    );
                  }).toList(),
                  menuMaxHeight: 38.0.h,
                  onChanged: (String? val) {
                    context.read<DropdownCubit>().selectValue(val);
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}


