import 'dart:convert';
import 'package:centavizers/cubits/manage_notification/get_manage_notification/get_update_notification_cubit.dart';
import 'package:centavizers/network_manager/rest_client.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'update_notification_state.dart';



class UpdateNotificationCubit extends Cubit<UpdateNotificationState> {
  UpdateNotificationCubit() : super(UpdateNotificationInitial());

  Future<void> updateNotificationData({
    required String key,
    required bool newValue,
    required Map<String, bool> currentState,
    required BuildContext context,
    bool isUpdate = false
  }) async {
      emit(UpdateNotificationLoading());
    try {
      final updatedState = Map<String, bool>.from(currentState);

      if (key == 'allPushNotifications') {
        updatedState['allPushNotifications'] = newValue;
        updatedState['challangeAlerts'] = newValue;
        updatedState['rewardAlerts'] = newValue;
        updatedState['deviceUpdates'] = newValue;
      } else {
        updatedState[key] = newValue;
        if (!newValue) updatedState['allPushNotifications'] = false;
      }

      final response = await RestClient.manageNotification(
        bodyParams: json.encode(updatedState),
      );

      if (response['success'] == true) {
        emit(UpdateNotificationLoaded(updatedState));
        context.read<GetNotificationCubit>().getGetNotificationData(isUpdate:isUpdate);
      } else {
        emit(UpdateNotificationError(errorMessage: response['message']??""));
      }
      toastMessage(response['message'].toString());
    } catch (e) {
      emit(UpdateNotificationError(errorMessage: e.toString()??""));
    }
  }
}

// class UpdateNotificationCubit extends Cubit<UpdateNotificationState> {
//   UpdateNotificationCubit() : super(UpdateNotificationInitial());
//
//  updateNotificationData() async {
//     if (!await isNetworkAvailable()) {
//       toastMessage(AppString.connectYourInternet);
//       return;
//     }
//      emit(UpdateNotificationLoading());
//     try {
//       var params = json.encode( {
//         "allPushNotifications":false,
//         "challangeAlerts":false,
//         "rewardAlerts":true,
//         "deviceUpdates":true});
//
//       final response = await  RestClient.manageNotification(bodyParams: params);
//       // if (response.success == true) {
//         emit(UpdateNotificationLoaded(response));
//       // } else {
//       //   emit(UpdateNotificationError());
//       // }
//
//       toastMessage(response.message.toString());
//
//     } catch (error) {
//       emit(UpdateNotificationError());
//     }
//   }
// }
