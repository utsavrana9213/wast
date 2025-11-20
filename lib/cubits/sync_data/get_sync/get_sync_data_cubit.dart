// import 'package:centavizers/helpers/string_helper.dart';
// import 'package:centavizers/models/sync_model/post_sync_data_model.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../network_manager/rest_client.dart';
// import '../../../utils/connectivity.dart';
// import '../../../utils/toast_message.dart';
// part 'get_sync_data_state.dart';
//
// class GetSyncDataCubit extends Cubit<GetSyncDataState> {
//   GetSyncDataCubit() : super(GetSyncDataInitial());
//
//   Future<void> getSyncData() async {
//     if (!await isNetworkAvailable()) {
//       toastMessage(AppString.connectYourInternet);
//       return;
//     }
//     emit(GetSyncDataLoading());
//
//     try {
//     RestClient.getSyncApi(sourceName: "google_fit").then((value){
//         if (value.success == true) {
//           emit(GetSyncDataLoaded(value));
//         }
//         else {
//           toastMessage(AppString.somethingWentWrong);
//           emit(GetSyncDataError());
//         }
//       });
//
//
//     } catch (error) {
//       emit(GetSyncDataError());
//       debugPrint("Error during GetSyncData: $error");
//     }
//   }
// }
//
//
