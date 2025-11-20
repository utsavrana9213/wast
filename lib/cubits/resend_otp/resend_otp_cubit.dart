import 'dart:convert';
import 'package:centavizers/helpers/string_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../network_manager/rest_client.dart';
import '../../screens/auth_screen/signup_screen.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';
part 'resend_otp_state.dart';

class ResendOtpCubit extends Cubit<ResendOtpState> {
  ResendOtpCubit() : super(ResendOtpInitial());

  resendOtp (String email, BuildContext context) async {
    

    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      emit(ResendOtpLoading());

      var params = json.encode(
          {
            "email":email,
          }
      );
      RestClient.resendOtp(params).then((value){
        emit(ResendOtpLoaded());
        toastMessage(value.message??"");
        // showCustomSnackBar(context, 'please use otp for verification : ${value.data?.otp??""}');
        showCustomCupertinoDialog(context, 'Please use otp for verification : ${value.data?.otp??""}');

      }).onError((error, stackTrace){
        emit(ResendOtpError());
      });
    }
  }
}
