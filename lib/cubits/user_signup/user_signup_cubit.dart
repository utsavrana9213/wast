import 'dart:convert';
import 'dart:io';
import 'package:centavizers/cubits/user_signup/user_signup_state.dart';
import 'package:centavizers/helpers/string_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../helpers/storage_helper.dart';
import '../../network_manager/rest_client.dart';
import '../../routes/routes_name.dart';
import '../../screens/auth_screen/signup_screen.dart';
import '../../services/firebase_services/push_notification.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';

class UserSignupCubit extends Cubit<UserSignupState> {
  UserSignupCubit() : super(UserSignupInitial());


  userSignUp (BuildContext context,
      String fullName ,
      String email,
      String password,
      String mobileNumber) async {
    

    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{

      emit(UserSignupLoading());

      // String phone = mobileNumber.replaceAll('-', '');
      String fcmToken = await PushNotification().getDeviceToken();


      var params = json.encode(
          {
            "name": fullName,
              "email":email,
              "password":password,
              "phoneNumber":mobileNumber,
              "countryCode": "",
              "deviceToken": fcmToken,
              "deviceId": StorageHelper().getDeviceId(),
              "deviceType": Platform.isIOS ? 'iOS' : 'Android'
            }
      );
print("params========>${params}");
      RestClient.userSignUp(params).then((value){
        emit(UserSignupLoaded());
        if(value.success == true){
          Map userSignupData = {
          "name": fullName,
          "email":email,
          "password":password,
          "countryCode": "",
          "phoneNumber":mobileNumber,
          "deviceToken":fcmToken,
          "deviceId": StorageHelper().getDeviceId(),
          "deviceType": Platform.isIOS ? 'iOS' : 'Android'
          };

          StorageHelper().setUserEmail(value.data?.email??"");
          StorageHelper().setUserMobileNumber(value.data?.phoneNumber.toString()??"");
          StorageHelper().setUserName(value.data?.name.toString()??"");
          Navigator.pushNamed(context, RouteName.verificationCode,
              arguments: {
                'userSignupData': userSignupData,
              });
        }else{
          toastMessage(AppString.somethingWentWrong);
        }
        //----showing otp here --------
        // showCustomSnackBar(context, 'Please use otp for verification : ${value.data?.otp??""}');
        showCustomCupertinoDialog(context, 'Please use otp for verification : ${value.data?.otp??""}');

      }).onError((error, stackTrace){
        emit(UserSignupError());
      });
    }
  }
}
