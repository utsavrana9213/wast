import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';


class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  // List<AlarmSettings> alarms = [];
  // Notifications? notifications;

  // static StreamSubscription<AlarmSet>? ringSubscription;
  // static StreamSubscription<AlarmSet>? updateSubscription;

  // void checkPermission() {
  //   setState(() {
  //     AlarmPermissions.checkNotificationPermission().then((_) => AlarmPermissions.checkAndroidScheduleExactAlarmPermission(),);
  //     unawaited(loadAlarms());
  //     ringSubscription ??= Alarm.ringing.listen(ringingAlarmsChanged);
  //     updateSubscription ??= Alarm.scheduled.listen((_) {
  //       unawaited(loadAlarms());
  //     });
  //     notifications = Notifications();
  //   });
  // }

  // Future<void> loadAlarms() async {
  //   final updatedAlarms = await Alarm.getAlarms();
  //   updatedAlarms.sort((a, b) => a.dateTime.isBefore(b.dateTime) ? 0 : 1);
  //   setState(() {alarms = updatedAlarms;});
  // }
  //
  // Future<void> ringingAlarmsChanged(AlarmSet alarms) async {
  //   if (alarms.alarms.isEmpty) return;
  //   unawaited(loadAlarms());
  // }

  // @override
  // void dispose() {
  //   ringSubscription?.cancel();
  //   updateSubscription?.cancel();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    onTapScreen(screenTitle) async {
      // if (hashNetwork) {
      switch (screenTitle) {
        case ('Profile'):
          Navigator.pushNamed(context, RouteName.editProfile);
          break;
          case ('Logout'):
          _showLogOutBottomSheet(context);
          break;
          case ('Delete Account'):
            _showDeleteAcBottomSheet(context);
          break;
          case ('Reset Password'):
            Navigator.pushNamed(context, RouteName.changePassword);
            break;
          case ('FAQs'):
          Navigator.pushNamed(context, RouteName.faqS);
          break;
          case ('Manage Notifications'):
          Navigator.pushNamed(context, RouteName.manageNotification);
          break;
          case ('Terms and  Conditions'):
          Navigator.pushNamed(context, RouteName.staticContentView, arguments: {"title" : AppString.termsAndCondition,  "content": "terms"});
          break;
        case ('Privacy Policy'):
          Navigator.pushNamed(context, RouteName.staticContentView, arguments: {"title" : AppString.privacyPolicy,  "content": "privacy"});
          break;
          case ('About Us'):
          Navigator.pushNamed(context, RouteName.staticContentView, arguments: {"title" : AppString.aboutUs,  "content": "about"});
          break;
          case ('Help and Support'):
          Navigator.pushNamed(context, RouteName.helpSupport);
          break;
          // case ('Setup Alert'):
          //   checkPermission();
          // Navigator.pushNamed(context, RouteName.AlarmEditScreen);
         //  break;
         //  case ('Stop Alert'):
         //  Alarm.stopAll();
         // print("stop========>");
         //  break;

        default:
        // toastMessage("Oops! No route avilable.");
      }
    }


    // final filteredOptions = options.where((item) {
    //   if (item['title'] == 'Reset Password') {
    //     return StorageHelper().getGoogleToken().isEmpty;
    //   }
    //   return true;
    // }).toList();



    return Scaffold(
      appBar: AppBar(
        title: const  Text(
        AppString.setting,
        style: TextStyle(color: ColorHelper.primaryColor,
            fontSize: FontHelper.size_22,
            fontWeight: FontHelper.bold),),
        leading: const BackButtonWidget(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DimensHelper.dimens_20),
        child:

        // Column(
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   children: [
        // const  WatchCard(),
        //  const SizedBox(height: DimensHelper.dimens_20),
        // Column(
        //   children: [
        ListView.separated(
          itemCount: options.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final item = options[index];
            return Tooltip(
              message: item['title'] ?? "",
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
                  color: ColorHelper.whiteColor,
                  border: Border.all(color: ColorHelper.grey300),
                  boxShadow: [
                    BoxShadow(
                      color: ColorHelper.greyColor.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 3,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
                child: ListTile(
                  leading: Image.asset(
                    item['icon'].toString(),
                    height: DimensHelper.dimens_26,
                    color: ColorHelper.greyIcon2Color,
                  ),
                  title: Text(
                    item['title'] ?? "",
                    style: const TextStyle(
                      color: ColorHelper.greyIcon2Color,
                      fontSize: DimensHelper.dimens_16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: item["title"] == "Logout" ?
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text("App Version : ${StorageHelper().getAppVersionId()}"),
                      const SizedBox(width: DimensHelper.dimens_20),
                      const Icon(Icons.arrow_forward, color: ColorHelper.primaryColor)
                    ],) :
                  const Icon(Icons.arrow_forward, color: ColorHelper.primaryColor),
                  onTap: () => onTapScreen(item['title'] ?? ""),
                ),
              ),
            );
          },
          separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_14),
        ),
        //     const SizedBox(height: 20.0),
        //     Text("App Version : ${StorageHelper().getAppVersionId()}")
        //   ],
        // )



        //     const SizedBox(height: DimensHelper.dimens_40),
        //   ],
        // ),
      ),
    );
  }

//-------logout sheet --------------------
  void _showDeleteAcBottomSheet(BuildContext context) {
    showModalBottomSheet(
      // isDismissible: true,
      context: context,
      elevation: 0,
      backgroundColor: ColorHelper.primaryColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(DimensHelper.dimens_40)),
      ),
      builder: (BuildContext context) {return _buildDeleteAcBottomSheetWidget(context);},
    );
  }

  Widget _buildDeleteAcBottomSheetWidget(BuildContext context) {
    return SingleChildScrollView(padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        width: double.maxFinite,
        decoration: const BoxDecoration(
            color: ColorHelper.primaryColor,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(DimensHelper.dimens_40),
              topLeft: Radius.circular(DimensHelper.dimens_40),
            )
        ),
        padding: EdgeInsets.symmetric(horizontal: context.globalSize.width / DimensHelper.dimens_10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(AppImages.settingDelete,
              color: ColorHelper.secondaryColor,
              width: context.globalSize.width / DimensHelper.dimens_4,
              height: context.globalSize.height / DimensHelper.dimens_4,
            ),
            const Text(
              AppString.delete,
              style: TextStyle(
                color: ColorHelper.whiteColor,
                fontWeight: FontHelper.bold,
                fontSize: FontHelper.size_24,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: DimensHelper.dimens_20),
            const Text(
              AppString.deleteConfirmation,
              style: TextStyle(
                color: ColorHelper.whiteColor,
                fontWeight: FontHelper.regular,
                fontSize: FontHelper.size_16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: DimensHelper.dimens_40),

            // CommonButton(
            //   bgColor: ColorHelper.whiteColor,
            //   onPress: () {
            //     context.read<StorageCubit>().clearStorage();
            //     StorageHelper().clear();
            //     toastMessage(AppString.deleteMessage);
            //   },
            //   // => Navigator.pushNamed(context, RouteName.syncWatchData),
            //   child: arrowButtonRow(
            //     title: AppString.confirm,
            //     titleColor: ColorHelper.primaryColor,
            //     leftIconColor: Colors.transparent,
            //     rightIconColor: ColorHelper.secondaryColor,
            //   ),
            // ),

            BlocProvider(
              create: (context) => DeleteAccountCubit(),
              child: BlocBuilder<DeleteAccountCubit, DeleteAccountState>(
                builder: (context, state) {
                  return CommonButton(
                    bgColor: ColorHelper.whiteColor,
                    onPress: () {
                      if(state is DeleteAccountLoading){}
                      else{context.read<DeleteAccountCubit>().deleteAccount(context);
                      }
                    },
                    // => Navigator.pushNamed(context, RouteName.syncWatchData),
                    child:
                    state is DeleteAccountLoading ? loadingButton(color: ColorHelper.primaryColor) :
                    arrowButtonRow(
                      title: AppString.confirm,
                      titleColor: ColorHelper.primaryColor,
                      leftIconColor: Colors.transparent,
                      rightIconColor: ColorHelper.secondaryColor,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: DimensHelper.dimens_20),

            CommonButton(
              bgColor: ColorHelper.primaryColor,
              onPress: () => Navigator.pop(context),
              child:
              // state is UserLogInLoading ? loadingButton() :
              arrowButtonRow(
                  title: AppString.cancel,
                  titleColor: ColorHelper.whiteColor,
                  leftIconColor: Colors.transparent,
                  rightIconColor: Colors.transparent
              ),
            ),
            const SizedBox(height: DimensHelper.dimens_40),

          ],
        ),
      ),
    );
  }

//-------logout sheet --------------------
  void _showLogOutBottomSheet(BuildContext context) {
    showModalBottomSheet(
      // isDismissible: true,
      context: context,
      elevation: 0,
      backgroundColor: ColorHelper.primaryColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(DimensHelper.dimens_40)),
      ),
      builder: (BuildContext context) {
        return _buildBottomSheetWidget(context); // Your bottom sheet widget
      },
    );
  }

  Widget _buildBottomSheetWidget(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: MediaQuery
          .of(context)
          .viewInsets
          .bottom,
      ),
      child: Container(
        width: double.maxFinite,
        decoration: const BoxDecoration(
            color: ColorHelper.primaryColor,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(DimensHelper.dimens_40),
              topLeft: Radius.circular(DimensHelper.dimens_40),
            )
        ),
        padding: EdgeInsets.symmetric(horizontal: context.globalSize.width / DimensHelper.dimens_10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(AppImages.logOutUser,
              width: context.globalSize.width / DimensHelper.dimens_4,
              height: context.globalSize.height / DimensHelper.dimens_4,
            ),
            const Text(
              AppString.logOut,
              style: TextStyle(
                color: ColorHelper.whiteColor,
                fontWeight: FontHelper.bold,
                fontSize: FontHelper.size_24,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: DimensHelper.dimens_20),
            const Text(
              AppString.logoutConfirmation,
              style: TextStyle(
                color: ColorHelper.whiteColor,
                fontWeight: FontHelper.regular,
                fontSize: FontHelper.size_16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: DimensHelper.dimens_40),


            BlocProvider(
              create: (context) => LogOutCubit(),
              child: BlocBuilder<LogOutCubit, LogOutState>(
                builder: (context, state) {
                  return CommonButton(
                    bgColor: ColorHelper.whiteColor,
                    onPress: () {
                      if(state is LogOutLoading){}
                      else{context.read<LogOutCubit>().logOut(context);}
                    },
                    // => Navigator.pushNamed(context, RouteName.syncWatchData),
                    child:
                    state is LogOutLoading ? loadingButton(color: ColorHelper.primaryColor) :
                    arrowButtonRow(
                      title: AppString.confirm,
                      titleColor: ColorHelper.primaryColor,
                      leftIconColor: Colors.transparent,
                      rightIconColor: ColorHelper.secondaryColor,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: DimensHelper.dimens_20),

            CommonButton(
              bgColor: ColorHelper.primaryColor,
              onPress: () => Navigator.pop(context),
              child:
              // state is UserLogInLoading ? loadingButton() :
              arrowButtonRow(
                  title: AppString.cancel,
                  titleColor: ColorHelper.whiteColor,
                  leftIconColor: Colors.transparent,
                  rightIconColor: Colors.transparent
              ),
            ),
            const SizedBox(height: DimensHelper.dimens_40),

          ],
        ),
      ),
    );
  }
}





