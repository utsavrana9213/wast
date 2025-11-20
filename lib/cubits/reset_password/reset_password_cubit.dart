import 'dart:convert';
import 'package:centavizers/helpers/string_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../network_manager/rest_client.dart';
import '../../routes/routes_name.dart';
import '../../screens/auth_screen/reset_password.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';
part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit() : super(ResetPasswordInitial());

  resetPassword (BuildContext context, String email, String password) async {
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      emit(ResetPasswordLoading());

      var params = json.encode({"newPassword":password});

      RestClient.resetPassword(params).then((value){
        emit(ResetPasswordLoaded());
        showBottomSheetWidget(context,
              () => Navigator.pushNamedAndRemoveUntil(context, RouteName.logIn, (route) => false),
            AppString.backToSignIn
        );

        // toastMessage(value.message??"");
      }).onError((error, stackTrace){
        emit(ResetPasswordError());
      });
    }
  }
  
}
