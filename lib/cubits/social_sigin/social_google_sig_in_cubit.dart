import 'dart:convert';
import 'dart:io';
import 'package:centavizers/helpers/string_helper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../components/print_value.dart';
import '../../helpers/storage_helper.dart';
import '../../models/auth_model/social_login_model.dart';
import '../../network_manager/rest_client.dart';
import '../../routes/routes_name.dart';
import '../../services/firebase_services/push_notification.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';

part 'social_google_sig_in_state.dart';

class SocialGoogleSigInCubit extends Cubit<SocialGoogleSigInState> {
  SocialGoogleSigInCubit() : super(SocialGoogleSigInInitial());

  socialGoogleSignIn ({required BuildContext context}) async {
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else {
      try {
        emit(SocialGoogleSigInLoading());
        
        final GoogleSignIn googleSignIn = Platform.isIOS
            ? GoogleSignIn(
                clientId:
                    '410517362547-0u5fv5f7a8t8ho9napm7s95hp3vbc348.apps.googleusercontent.com',
              )
            : GoogleSignIn();
        
        // If user is already signed in, sign them out first to ensure fresh authentication
        if (await googleSignIn.isSignedIn()) {
          await googleSignIn.signOut();
        }
        
        final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
        
        // If user cancelled the sign-in process
        if (googleUser == null) {
          emit(SocialGoogleSigInError());
          return;
        }

        // Get authentication details
        final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
        StorageHelper().setGoogleToken(googleAuth.accessToken ?? "");
        
        // Create Firebase credential
        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken, 
          idToken: googleAuth.idToken
        );
        
        // Sign in with Firebase
        UserCredential userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
        String fcmToken = await PushNotification().getDeviceToken();

        // Prepare parameters for backend API
        var params = json.encode({
          "name": userCredential.user?.displayName ?? "",
          "email": userCredential.user?.email ?? "",
          "countryCode": "",
          "phoneNumber": userCredential.user?.phoneNumber ?? "",
          "socialId": userCredential.user?.uid ?? '',
          "socialType": "google",
          "deviceToken": fcmToken,
          "deviceId": StorageHelper().getDeviceId(),
          "deviceType": Platform.isIOS ? 'iOS' : 'Android'
        });
        
        // Call backend API for social login
        try {
          final value = await RestClient.socialLogIn(params);
          
          if (value.success == true) {
            // Store user data in local storage
            StorageHelper().setIsFirstLaunch();
            StorageHelper().setUserBearerToken(value.data?.token ?? "");
            StorageHelper().setUserId(value.data?.user?.sId ?? "");
            StorageHelper().setUserEmail(value.data?.user?.email ?? "");
            StorageHelper().setUserMobileNumber(value.data?.user?.phoneNumber.toString() ?? "");
            StorageHelper().setUserName(value.data?.user?.name.toString() ?? "");
            StorageHelper().setProfileImage(value.data?.user?.profilePic.toString() ?? "");
            StorageHelper().setUserRef(value.data?.user?.referralNumber.toString() ?? "");
            StorageHelper().setRefBy(value.data?.user?.refferedBy.toString() ?? "");
            StorageHelper().setUserLogInType('google');
            
            emit(SocialGoogleSigInLoaded(value));
            
            // Show success message and navigate to next screen
            toastMessage(value.message ?? "Login successful");
            Navigator.pushNamedAndRemoveUntil(context, RouteName.bottomBarTabs, (route) => false);
          } else {
            // Handle API error
            toastMessage(value.message ?? AppString.somethingWentWrong);
            await GoogleSignIn().signOut();
            emit(SocialGoogleSigInError());
          }
        } catch (error) {
          // Handle API call error
          toastMessage("Login failed. Please try again.");
          await GoogleSignIn().signOut();
          emit(SocialGoogleSigInError());
        }
      } catch (e) {
        // Handle Google Sign In errors
        await GoogleSignIn().signOut();
        
        if (e.toString().contains("firebase_auth/invalid-credential")) {
          toastMessage("Sign-in failed. Please check your device time or try again.");
        } else if (e.toString().contains("network_error")) {
          toastMessage("Network error. Please check your internet connection.");
        } else if (e.toString().contains("sign_in_canceled")) {
          toastMessage("Sign-in cancelled by user.");
        } else {
          toastMessage("Google sign-in failed. Please try again.");
        }
        
        printValue(tag: "Error While LogIn With Google:", e.toString());
        emit(SocialGoogleSigInError());
      }
    }
  }
}




//   var rewardedParams = json.encode({
//               "name":userCredential.user?.displayName ?? "",
//               "email": userCredential.user?.email ?? "",
//               "countryCode":"",
//               "phoneNumber": userCredential.user?.phoneNumber ?? "",
//               "socialId": userCredential.user?.uid??'',
//               "socialType":"google",
//               "deviceToken": fcmToken,
//               "deviceId": StorageHelper().getDeviceId(),
//               "deviceType": Platform.isIOS ? 'iOS' : 'Android',
//               "sharerWalletId": "",
//               "sharerUserId": "",
//               "coinAmmount": "",
//             });