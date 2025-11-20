import 'package:centavizers/cubits/manage_notification/get_manage_notification/get_update_notification_cubit.dart';
import 'package:centavizers/cubits/manage_notification/get_manage_notification/get_update_notification_state.dart';
import 'package:centavizers/cubits/manage_notification/update_notification/update_notification_cubit.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class ManageNotification extends StatefulWidget {
  const ManageNotification({super.key});

  @override
  State<ManageNotification> createState() => _ManageNotificationState();
}

class _ManageNotificationState extends State<ManageNotification> {
  bool allPushNotifications = false;
  bool challengeAlerts = false;
  bool rewardAlerts = false;
  bool deviceUpdates = false;

  @override
  void initState() {
    super.initState();
     PushNotification().requestPermission().then((isGranted){
       if(isGranted== false){
         WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
           context.read<UpdateNotificationCubit>().updateNotificationData(
             key: 'allPushNotifications',
             newValue: false,
             currentState: {
               'allPushNotifications': allPushNotifications,
               'challangeAlerts': challengeAlerts,
               'rewardAlerts': rewardAlerts,
               'deviceUpdates': deviceUpdates,
             },
             context: context,
             isUpdate: true,
           );
         });
       }
       else{
         WidgetsBinding.instance.addPostFrameCallback((_) {
           context.read<GetNotificationCubit>().getGetNotificationData();
         });
       }
     });
  }



  Future<void> _onToggle(String key, bool newValue,title) async {
    if (!newValue) {
      final shouldProceed = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          elevation: 0.0,
          backgroundColor: ColorHelper.whiteColor,
          title: const Text(AppString.pleaseConfirmChanges,
              style: TextStyle(color: ColorHelper.black, fontWeight: FontHelper.medium2, fontSize: FontHelper.size_18)),
          content:  Text("${AppString.disableNotification} ${title.toString().toLowerCase()??""} notifications?",
              style: const TextStyle(color: ColorHelper.black, fontWeight: FontHelper.medium, fontSize: FontHelper.size_14)),
          actions: [
            Row(
              children: [
                Flexible(
                  child: CommonButton(
                    bgColor: ColorHelper.bgColor,
                    onPress: () => Navigator.of(context).pop(false),
                    buttonText: AppString.cancel,
                    buttonTextColor: ColorHelper.primaryColor,
                  ),
                ),
                const SizedBox(width: DimensHelper.dimens_20),
                Flexible(
                  child: CommonButton(
                    onPress: () => Navigator.of(context).pop(true),
                    buttonText: AppString.yes,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
      if (shouldProceed != true) return;
    }

    if(StorageHelper().getNotificationPermission()) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        context.read<UpdateNotificationCubit>().updateNotificationData(
          key: key,
          newValue: newValue,
          currentState: {
            'allPushNotifications': allPushNotifications,
            'challangeAlerts': challengeAlerts,
            'rewardAlerts': rewardAlerts,
            'deviceUpdates': deviceUpdates,
          },
          context: context,
          isUpdate: true,
        );
      });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showPermissionDialog();
      });
    }


  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppString.manageNotification,
            style: TextStyle(color: ColorHelper.primaryColor, fontSize: FontHelper.size_22, fontWeight: FontHelper.bold)),
        leading: const BackButtonWidget(),
      ),
      body: BlocConsumer<GetNotificationCubit, GetNotificationState>(
        listener: (context, state) {
          if (state is GetNotificationLoaded) {
            final data = state.data;
            setState(() {
              allPushNotifications = data['allPushNotifications'] ?? false;
              challengeAlerts = data['challangeAlerts'] ?? false;
              rewardAlerts = data['rewardAlerts'] ?? false;
              deviceUpdates = data['deviceUpdates'] ?? false;
            });

          }
        },
        builder: (context, state) {
          if (state is GetNotificationLoading) {
            return commonBoxShimmer(
              scrollDirection: Axis.vertical,
              itemCount: 4,
               gapPadding : const EdgeInsets.all(DimensHelper.dimens_10),
                height: DimensHelper.dimens_500,
            );
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                _buildSwitchTile('All Notifications', allPushNotifications, 'allPushNotifications'),
                _buildSwitchTile('Challenge Alerts', challengeAlerts, 'challangeAlerts'),
                _buildSwitchTile('Reward Alerts', rewardAlerts, 'rewardAlerts'),
                _buildSwitchTile('Device Updates', deviceUpdates, 'deviceUpdates'),
              ],
            ),
          );
        },
      ),
    );
  }



  Widget _buildSwitchTile(String title, bool value, String key) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_14),
      margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_10),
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
      child: SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(title,
            style: const TextStyle(
              color: ColorHelper.greyIcon2Color,
              fontSize: DimensHelper.dimens_16,
              fontWeight: FontWeight.bold,
            )),
        value: value,
        activeColor: ColorHelper.whiteColor,
        activeTrackColor: ColorHelper.primaryColor,
        inactiveThumbColor: ColorHelper.whiteColor,
        inactiveTrackColor: ColorHelper.greyIcon2Color,
        splashRadius: 30.0,
        onChanged: (bool newValue) => _onToggle(key, newValue,title),
      ),
    );
  }



  //-------show permission


  void _showPermissionDialog() {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.notifications_active_outlined, size:DimensHelper.dimens_40),
          const SizedBox(height: DimensHelper.dimens_20),
          const Text(
            'Enable Notifications',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              AppString.enableDis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child:  CommonButton(
                  bgColor: ColorHelper.greyIcon2Color,
                  onPress: ()  async {
                    Navigator.pop(context);
                  },
                  buttonText: AppString.notNow,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CommonButton(
                  onPress: ()  async {
                Navigator.pop(context);
                await openAppSettings();
                },
                  buttonText: AppString.enable,
                ),
              ),
            ],
          ),
        ],
      )
        )
    );
  }


}







