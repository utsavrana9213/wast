import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';


currentLocation(){
  return BlocProvider(
    create: (_) => LocationCubit(),
    child: BlocBuilder<LocationCubit, LocationState>(
      builder: (context, state) {
        String locationText = StorageHelper().getLocation().isEmpty
        ? "Fetch you're location"
        : StorageHelper().getLocation();
        if (state is LocationLoading) {
          locationText = "fetching location...";
        } else if (state is LocationLoaded) {
          locationText = "${state.fullAddress}";
          WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            context.read<NearByRewardCubit>().getNearByRewardData();
          });
        } else if (state is LocationError) {
          toastMessage(state.message);
          locationText = state.message;
        }

        return Container(
          width: double.maxFinite,
          padding: const EdgeInsets.all(DimensHelper.dimens_10),
          decoration: BoxDecoration(
            color: ColorHelper.whiteColor,
            // border: Border.all(color: ColorHelper.chipsColor),
            borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(locationText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: FontHelper.size_14,
                    color: ColorHelper.greyIconColor,
                    fontWeight: FontHelper.medium),
              ),
              const SizedBox(height: DimensHelper.dimens_14),
              // const SizedBox(width: DimensHelper.dimens_20),
              CommonButton(
                onPress: () {
                  context.read<LocationCubit>().getCurrentLocation();
                },
                child: state is LocationLoading ?
                loadingButton() :
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.my_location,color: ColorHelper.whiteColor),
                    SizedBox(width: DimensHelper.dimens_10),
                    Text("Get location",
                        style: TextStyle(fontSize: DimensHelper.dimens_14,
                            color: ColorHelper.whiteColor,
                            fontWeight: FontHelper.medium2)),
                  ],
                ),
                // buttonText: "Get Location",
              ),
            ],
          ),
        );
      },
    ),
  );
}
