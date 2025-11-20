// import 'dart:convert';
// import 'package:centavizers/helpers/string_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../network_manager/rest_client.dart';
// import '../../utils/connectivity.dart';
// import '../../utils/toast_message.dart';
// part 'get_sync_data_state.dart';
//
// class PostSyncDataCubit extends Cubit<PostSyncDataState> {
//   PostSyncDataCubit() : super(PostSyncDataInitial());
//
//
//   postSyncData (BuildContext context) async {
//     
//
//     if(!await isNetworkAvailable()){
//       toastMessage(AppString.connectYourInternet);
//     }else{
//       emit(PostSyncDataLoading());
//
//       // String fcmToken = await PushNotification().getDeviceToken();
//
//       var params = json.encode(
//           {
//
//             "data":  [
//               {
//                 "uuid": "4f34c16f-c19d-49a7-b19a-472d60b7d947",
//                 "value": {
//                   "__type": "NumericHealthValue",
//                   "numericValue": 90
//                 },
//                 "type": "STEPS",
//                 "unit": "COUNT",
//                 "date": {
//                   "from": "2025-03-11T10:52:41.470",
//                   "to": "2025-03-11T11:12:41.470"
//                 },
//                 "source": {
//                   "platform": "googleHealthConnect",
//                   "deviceId": "unknown",
//                   "name": "cachet.plugins.example_app"
//                 },
//                 "recordingMethod": "manual"
//               },
//               {
//                 "uuid": "934e4c3e-3e33-4d18-9457-581468a96a51",
//                 "value": {
//                   "__type": "NumericHealthValue",
//                   "numericValue": 400.0
//                 },
//                 "type": "TOTAL_CALORIES_BURNED",
//                 "unit": "KILOCALORIE",
//                 "date": {
//                   "from": "2025-03-11T10:57:41.470",
//                   "to": "2025-03-11T11:12:41.470"
//                 },
//                 "source": {
//                   "platform": "googleHealthConnect",
//                   "deviceId": "unknown",
//                   "name": "cachet.plugins.example_app"
//                 },
//                 "recordingMethod": "automatic"
//               }
//             ],
//             "source": "google_fit" // google_fit // apple_healthkit
//           }
//       );
//
// print("post sync params ========> ${params}");
//
//       RestClient.postSyncApi(params).then((value){
//
//         if(value.success == true){
//
//
//           emit(PostSyncDataLoaded());
//
//         }else{
//           toastMessage(AppString.somethingWentWrong);
//           emit(PostSyncDataError());
//         }
//
//
//       }).onError((error, stackTrace){
//         emit(PostSyncDataError());
//       });
//     }
//   }
// }
//
//
// // StorageHelper().setUserBearerToken(value.data?.token??"");
// // StorageHelper().setUserId(value.data?.updatedUser?.sId??"");
// // StorageHelper().setUserEmail(value.data?.updatedUser?.email??"");
// // StorageHelper().setUserMobileNumber(value.data?.updatedUser?.phoneNumber.toString()??"");
// // StorageHelper().setUserName(value.data?.updatedUser?.name.toString()??"");
// // rememberMe == true ? StorageHelper().setIsFirstLaunch() : StorageHelper().setIsFirstLaunch(value: false);
// // Navigator.pushNamedAndRemoveUntil(context, RouteName.chooseYourWatch, (route) => false);
//
//
// // if(value.data?.isLocationHave == true){
// //   Navigator.pushNamedAndRemoveUntil(context, RouteName.bottomBarTabs, (route) => false);
// // }else{
// //   Navigator.pushNamedAndRemoveUntil(context, RouteName.conformationLocation, (route) => false);
// // }



// import 'dart:convert';
// import 'package:centavizers/helpers/string_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../network_manager/rest_client.dart';
// import '../../utils/connectivity.dart';
// import '../../utils/toast_message.dart';
// part 'post_sync_data_state.dart';
//
// class PostSyncDataCubit extends Cubit<PostSyncDataState> {
//   PostSyncDataCubit() : super(PostSyncDataInitial());
//
//   Future<void> postSyncData(BuildContext context, updatedListing) async {
//     if (!await isNetworkAvailable()) {
//       toastMessage(AppString.connectYourInternet);
//       return;
//     }
//     emit(PostSyncDataLoading());
// print("updatedListing======>${updatedListing}");
//     var params = json.encode({"data":  updatedListing
//     });
//
//     print("post sync params ========> ${params}");
//
//     try {
//       final value = await RestClient.postSyncApi(params);
// print("success========>${value}");
//       // if (value.success == true) {
//       //   emit(PostSyncDataLoaded());
//       // } else {
//       //   toastMessage(AppString.somethingWentWrong);
//       //   emit(PostSyncDataError());
//       // }
//     } catch (error) {
//       emit(PostSyncDataError());
//       debugPrint("Error during postSyncData:=======> $error");
//     }
//   }
// }



// [
//   {
//     "uuid": "4f34c16f-c19d-49a7-b19a-472d60b7d947",
//     "value": {
//       "__type": "NumericHealthValue",
//       "numericValue": 90
//     },
//     "type": "STEPS",
//     "unit": "COUNT",
//     "date": {
//       "from": "2025-03-11T10:52:41.470",
//       "to": "2025-03-11T11:12:41.470"
//     },
//     "source": {
//       "platform": "googleHealthConnect",
//       "deviceId": "unknown",
//       "name": "cachet.plugins.example_app"
//     },
//     "recordingMethod": "manual"
//   },
//   {
//     "uuid": "934e4c3e-3e33-4d18-9457-581468a96a51",
//     "value": {
//       "__type": "NumericHealthValue",
//       "numericValue": 400.0
//     },
//     "type": "TOTAL_CALORIES_BURNED",
//     "unit": "KILOCALORIE",
//     "date": {
//       "from": "2025-03-11T10:57:41.470",
//       "to": "2025-03-11T11:12:41.470"
//     },
//     "source": {
//       "platform": "googleHealthConnect",
//       "deviceId": "unknown",
//       "name": "cachet.plugins.example_app"
//     },
//     "recordingMethod": "automatic"
//   },
//   {
//     "uuid": "7cf8f10d-b3ab-403a-9191-f013ac522aed",
//     "value": {
//       "__type": "WorkoutHealthValue",
//       "workoutActivityType": "AMERICAN_FOOTBALL",
//       "totalEnergyBurned": 400,
//       "totalEnergyBurnedUnit": "KILOCALORIE",
//       "totalDistance": 2430,
//       "totalDistanceUnit": "METER",
//       "totalStepsUnit": "COUNT"
//     },
//     "type": "WORKOUT",
//     "unit": "NO_UNIT",
//     "date": {
//       "from": "2025-03-11T10:57:41.470",
//       "to": "2025-03-11T11:12:41.470"
//     },
//     "source": {
//       "platform": "googleHealthConnect",
//       "deviceId": "unknown",
//       "name": "cachet.plugins.example_app"
//     },
//     "recordingMethod": "unknown"
//   }
// ],
// "source": "google_fit" // google_fit // apple_healthkit