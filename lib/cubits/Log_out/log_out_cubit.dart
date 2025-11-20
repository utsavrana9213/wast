import 'dart:convert';
import 'package:centavizers/helpers/storage_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../helpers/string_helper.dart';
import '../../network_manager/local_storage_cubit.dart';
import '../../network_manager/rest_client.dart';
import '../../services/firebase_services/push_notification.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';
import 'log_out_state.dart';

class LogOutCubit extends Cubit<LogOutState> {
  LogOutCubit() : super(LogOutInitial());
  logOut (BuildContext context) async {
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      String fcmToken = await PushNotification().getDeviceToken();
      emit(LogOutLoading());
      var params = json.encode({"deviceToken": fcmToken});
      RestClient.logOutApi(params).then((value){
        emit(LogOutLoaded());
        context.read<StorageCubit>().clearStorage();
        StorageHelper().clear();
        toastMessage(value.message??"");
      }).onError((error, stackTrace){
        emit(LogOutError());
      });
    }
  }
}
