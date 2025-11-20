// import 'dart:convert';
// import 'package:bloc/bloc.dart';
// import 'package:dealshaq/network_manager/rest_client.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:meta/meta.dart';
// import '../../app_language/string_helper.dart';
// import '../../helpers/string_helper.dart';
// import '../../utils/connectivity.dart';
// import '../../utils/toast_message.dart';
//
// part 'forgot_resend_otp_state.dart';
//
// class ForgotResendOtpCubit extends Cubit<ForgotResendOtpState> {
//   ForgotResendOtpCubit() : super(ForgotResendOtpInitial());
//
//
//   forgotPasswordResendOtp (String email, BuildContext context) async {
//     final stringHelper = StringHelper.of(context)!;
//
//     if(!await isNetworkAvailable()){
//       toastMessage(stringHelper.connectYourInternet);
//     }else{
//       emit(ForgotResendOtpLoading());
//
//       var params = json.encode(
//           {
//             "email":email,
//           }
//       );
//
//       RestClient.forgotPasswordResendOTP(params).then((value){
//         toastMessage(value.message??'');
//         emit(ForgotResendOtpLoaded());
//       }).onError((error, stackTrace){
//         emit(ForgotResendOtpError());
//       });
//     }
//   }
//
// }
