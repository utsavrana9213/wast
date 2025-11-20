import 'dart:io';

import 'package:centavizers/utils/globle_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_ripple_animation/simple_ripple_animation.dart';
import '../../components/app_buttons.dart';
import '../../cubits/HealthCubit/health_cubit.dart';
import '../../cubits/HealthCubit/health_state.dart';
import '../../cubits/get_location_cubit/location_cubit.dart';
import '../../helpers/color_helper.dart';
import '../../helpers/dimens_helper.dart';
import '../../helpers/font_helper.dart';
import '../../helpers/storage_helper.dart';
import '../../helpers/string_helper.dart';
import '../../routes/routes_name.dart';
import '../../services/health_service/health_service_api.dart';
import '../../utils/app_images.dart';
import '../../utils/toast_message.dart';
import '../auth_screen/login_screen.dart';

class SyncDataScreen extends StatefulWidget {
  const SyncDataScreen({super.key});

  @override
  State<SyncDataScreen> createState() => _SyncDataScreenState();
}

class _SyncDataScreenState extends State<SyncDataScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((callback){
      // Use Health Connect directly without Google Fit dependency
      context.read<HealthCubit>().fetchCurrentMonthData(context);
    });
    super.initState();
  }


  // apiCalling() async  {
  //  await requestInitialPermissions();
  //   await context.read<HealthCubit>().fetchCurrentMonthData(context);
  // }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   leading: const BackButtonWidget(),
      // ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20, vertical: DimensHelper.dimens_50),
          child: _buildContentView(),
        ),
      ),
    );
  }

  Widget _buildContentView() {
    return
      BlocBuilder<HealthCubit, HealthState>(
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BlocBuilder<GetSyncDataCubit, GetSyncDataState>(
              //   builder: (context, state) {
              //     return
              Text(
                state.isLoading
                    ?  AppString.syncYourData
                    : AppString.dataSyncedDone,
                style: const TextStyle(
                  color: ColorHelper.primaryColor,
                  fontSize: FontHelper.size_22,
                  fontWeight: FontHelper.bold,
                ),
              ),
              //   },
              // ),
              const SizedBox(height: DimensHelper.dimens_10),
              BlocBuilder<HealthCubit, HealthState>(
                builder: (context, state) {
                  return Text(
                    AppString.syncYourDataDes,
                    style: TextStyle(
                      color: state.isLoading ?  ColorHelper.greyColor : ColorHelper.whiteColor,
                      fontSize: FontHelper.size_16,
                      fontWeight: FontHelper.regular,
                    ),
                  );
                },
              ),
              SizedBox(height: context.globalSize.height / DimensHelper.dimens_6),
              _buildRipple(),
              SizedBox(height: context.globalSize.height / DimensHelper.dimens_4),
              // state is GetSyncDataLoaded ?
              _buildSyncButton()
                  // : const SizedBox()
            ],
          );
        },
      );
  }



  Widget _buildRipple() {
    return Center(
      child: RippleAnimation(
        color: ColorHelper.primaryColor,
        delay: const Duration(milliseconds: 200),
        repeat: true,
        minRadius: DimensHelper.dimens_100,
        maxRadius: DimensHelper.dimens_100,
        ripplesCount: 4,
        duration: const Duration(milliseconds: 5 * 400),
        child: CircleAvatar(
          radius: DimensHelper.dimens_80,
          backgroundColor: ColorHelper.primaryColor,
          child: Image.asset(
            AppImages.syncWatch,
            height: context.globalSize.height / DimensHelper.dimens_8,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }

  Widget _buildSyncButton() {

   return
    //  BlocBuilder<HealthCubit, HealthState>(
    //   builder: (context, state) {
    //     // if (state.isLoading) {}
    //     // else {
    //     //
    //     // }
    //
    //     return CommonButton(onPress: () {
    //         if (state.isLoading) {
    //           return;
    //         }else {
    //           Navigator.pushNamedAndRemoveUntil(context, RouteName.bottomBarTabs, (route) => false);
    //         }
    //       },
    //       child:
    //       // state.isLoading ? loadingButton() :
    //       arrowButtonRow(
    //         title: AppString.getStart,
    //         leftIconColor: Colors.transparent,
    //         rightIconColor: ColorHelper.secondaryColor,
    //       ),
    //     );
    //
    //     // return CommonButton(
    //     //     onPress: () => context.read<HealthCubit>().fetchCurrentMonthData(),
    //     //     //   onPress: ()  { Navigator.push(context, MaterialPageRoute(builder: (context) => const StepsScreen()));},
    //     //     buttonMargin: EdgeInsets.symmetric(
    //     //         horizontal: context.globalSize.width / DimensHelper.dimens_20,
    //     //         vertical: context.globalSize.height / DimensHelper.dimens_30
    //     //     ),
    //     //     buttonText: AppString.syncYourData
    //     //   // buttonText: AppString.pairYourDevice
    //     // );
    //   },
    // );
     CommonButton(onPress: () {
       WidgetsBinding.instance.addPostFrameCallback((callback){
         showSelectionPopup(context).then((onValue){
           Navigator.pushNamedAndRemoveUntil(context, RouteName.bottomBarTabs, (route) => false);
         });
       });
 },
       child:
       // state.isLoading ? loadingButton() :
       arrowButtonRow(
         title: AppString.getStart,
         leftIconColor: Colors.transparent,
         rightIconColor: ColorHelper.secondaryColor,
       ),
     );
  }
}

