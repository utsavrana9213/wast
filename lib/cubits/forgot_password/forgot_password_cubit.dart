import 'dart:convert';
import 'package:centavizers/helpers/string_helper.dart';
import 'package:centavizers/screens/auth_screen/signup_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../network_manager/rest_client.dart';
import '../../routes/routes_name.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';
part 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit() : super(ForgotPasswordInitial());


  forgotPassword (BuildContext context,String email) async {
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      emit(ForgotPasswordLoading());

      var params = json.encode(
          {
            "email":email,
          }
      );

      RestClient.forgotPassword(params).then((value){
        emit(ForgotPasswordLoaded());
        Navigator.pushNamed(context, RouteName.verificationCodeForForgotPassword,
        arguments: {'email' : email});
        // showCustomSnackBar(context, 'Please use otp for verification : ${value.data?.otp??""}');
        showCustomCupertinoDialog(context, 'Please use otp for verification : ${value.data?.otp??""}');
      }).onError((error, stackTrace){
        emit(ForgotPasswordError());
      });
    }
  }

}
