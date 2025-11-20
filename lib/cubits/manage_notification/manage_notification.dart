// import 'package:centavizers/models/setting_model/notification_setting_model.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class ManageNotificationCubit extends Cubit<NotificationManageSettings> {
//   ManageNotificationCubit()
//       : super(NotificationManageSettings(
//     allPushNotifications: false,
//     challengeAlert: false,
//     rewardAlert: false,
//     deviceUpdates: false,
//   ));
//
//   void toggleNotification(String key, bool value) {
//     final current = state.toMap();
//
//     if (key == 'allPushNotifications') {
//       final updated = NotificationManageSettings(
//         allPushNotifications: value,
//         challengeAlert: value,
//         rewardAlert: value,
//         deviceUpdates: value,
//       );
//       // context.read<UpdateNotificationCubit>().updateNotificationData();
//
//       emit(updated);
//     } else {
//       final updatedMap = {...current, key: value};
//
//       final allEnabled = updatedMap.entries.where((entry) => entry.key != 'allPushNotifications').every((entry) => entry.value == true);
//
//       updatedMap['allPushNotifications'] = allEnabled;
//
//       emit(NotificationManageSettings.fromMap(updatedMap));
//     }
//   }
// }




