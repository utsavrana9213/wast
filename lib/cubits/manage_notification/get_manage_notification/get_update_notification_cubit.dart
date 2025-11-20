import 'package:centavizers/network_manager/rest_client.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'get_update_notification_state.dart';

class GetNotificationCubit extends Cubit<GetNotificationState> {
  GetNotificationCubit() : super(GetNotificationInitial());

  Future<void> getGetNotificationData({bool? isUpdate = false}) async {
    // if(isUpdate != true) {
      emit(GetNotificationLoading());
    // }
    try {
      final response = await RestClient.getNotification();
      if (response['success'] == true) {
        emit(GetNotificationLoaded(response['data'][0]));
      } else {
        emit(GetNotificationError(response['message']));
      }
    } catch (e) {
      emit(GetNotificationError(e.toString()));
    }
  }
}



// class GetNotificationCubit extends Cubit<GetNotificationState> {
//   GetNotificationCubit() : super(GetNotificationInitial());
//
//  getGetNotificationData() async {
//     if (!await isNetworkAvailable()) {
//       toastMessage(AppString.connectYourInternet);
//       return;
//     }
//      emit(GetNotificationLoading());
//     try {
//       final response = await  RestClient.getNotification();
//       print("data===>${response}");
//       // if (response.success == true) {
//         emit(GetNotificationLoaded(response));
//       // } else {
//       //   emit(GetNotificationError());
//       // }
//
//       toastMessage(response.message.toString());
//
//     } catch (error) {
//       emit(GetNotificationError());
//     }
//   }
// }
