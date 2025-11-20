import 'dart:convert';
import 'package:centavizers/helpers/string_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../network_manager/rest_client.dart';
import '../../routes/routes_name.dart';
import '../../screens/auth_screen/reset_password.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';
import 'change_user_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit() : super(ChangePasswordInitial());


  changePassword (BuildContext context, String oldPassword, String newPassword) async {
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      emit(ChangePasswordIsLoading());

      var params = json.encode({"oldPassword":oldPassword, "newPassword":newPassword});

      RestClient.changePassword(params).then((value){
        emit(ChangePasswordLoaded());
        showBottomSheetWidget(context,
              () => Navigator.pushNamedAndRemoveUntil(context, RouteName.bottomBarTabs, (route) => false),
          AppString.backToHome
        );
        // toastMessage(value.message??"");
      }).onError((error, stackTrace){
        emit(ChangePasswordError());
      });
    }
  }
  
}
