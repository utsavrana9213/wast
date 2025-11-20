// import 'dart:convert';
//
// import 'package:bloc/bloc.dart';
// import 'package:dealshaq/network_manager/rest_client.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:meta/meta.dart';
// import '../../app_language/string_helper.dart';
// import '../../helpers/string_helper.dart';
// import '../../routes/routes_name.dart';
// import '../../utils/connectivity.dart';
// import '../../utils/toast_message.dart';
// part 'verify_forgot_password_state.dart';
//
// class VerifyForgotPasswordCubit extends Cubit<VerifyForgotPasswordState> {
//   VerifyForgotPasswordCubit() : super(VerifyForgotPasswordInitial());
//
//
//   verifyOtp (BuildContext context, String email, int otp) async {
//     final stringHelper = StringHelper.of(context)!;
//
//     if(!await isNetworkAvailable()){
//       toastMessage(stringHelper.connectYourInternet);
//     }else{
//       emit(VerifyForgotPasswordLoading());
//
//       var params = json.encode(
//           {
//             "email":email,
//             "otp":otp
//           }
//       );
//
//       RestClient.verifyForgotPasswordOTP(params).then((value){
//
//         emit(VerifyForgotPasswordLoaded());
//
//         Navigator.popAndPushNamed(context, RouteName.resetPassword,
//         arguments: {
//           'userEmail' : email
//         });
//
//       }).onError((error, stackTrace){
//         emit(VerifyForgotPasswordError());
//       });
//     }
//   }
//
// }
