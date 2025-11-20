import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:centavizers/helpers/string_helper.dart';
import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import '../../components/print_value.dart';
import '../../helpers/storage_helper.dart';
import '../../models/auth_model/social_login_model.dart';
import '../../network_manager/rest_client.dart';
import '../../routes/routes_name.dart';
import '../../services/firebase_services/push_notification.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';

part 'social_apple_sign_in_state.dart';

class SocialAppleSignInCubit extends Cubit<SocialAppleSignInState> {
  SocialAppleSignInCubit() : super(SocialAppleSignInInitial());

  socialAppleSignIn ({required BuildContext context}) async {

    
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else {
      try {

        const String charset = '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
        final rawNonce = List.generate(32, (_) => charset[Random.secure().nextInt(charset.length)]).join();
        final digest = sha256.convert(utf8.encode(rawNonce));
        final String nonce = digest.toString();

        AuthorizationCredentialAppleID authorizationCredentialAppleID = await SignInWithApple.getAppleIDCredential(
          scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName],
          nonce: nonce,

            /*webAuthenticationOptions: WebAuthenticationOptions(
                clientId: "470599093403-k6v43g2jo3o7bmjvn4lakdb16lq7av4t.apps.googleusercontent.com",
                redirectUri: Uri.parse('https://centavizer-project-ae28a.firebaseapp.com/__/auth/handler'))*/
        );

        printValue(tag: 'authorizationCredentialAppleID:', authorizationCredentialAppleID.toString());

        final oauthCredential = OAuthProvider("apple.com").credential(
          idToken: authorizationCredentialAppleID.identityToken,
          rawNonce: rawNonce,
          accessToken: authorizationCredentialAppleID.authorizationCode,
        );

        final FirebaseAuth auth = FirebaseAuth.instance;
        final authResult = await auth.signInWithCredential(oauthCredential);
        String fcmToken = await PushNotification().getDeviceToken();
        String name = "";
        if(authResult.user?.displayName == null || authResult.user?.displayName == ""){
          List<String> displayName = authResult.user!.email!.split('@');
          name = displayName[0];
        }else{
          name = authResult.user?.displayName ?? "";
        }


        var params = json.encode(
            {
              "name":name,
              "email": authResult.user?.email ?? "",
              "countryCode": '',
              "phoneNumber": authResult.user?.phoneNumber ?? "",
              "socialId": authResult.user?.uid ??"",
              "socialType":"apple",
              "deviceToken": fcmToken,
              "deviceId": StorageHelper().getDeviceId(),
              "deviceType": Platform.isIOS ? 'iOS' : 'Android'
            }
        );
        RestClient.socialLogIn(params).then((value) async {
          if (value.success == true) {
            StorageHelper().setIsFirstLaunch();
            StorageHelper().setUserBearerToken(value.data?.token??"");
            StorageHelper().setUserId(value.data?.user?.sId??"");
            StorageHelper().setUserEmail(value.data?.user?.email??"");
            StorageHelper().setUserMobileNumber(value.data?.user?.phoneNumber.toString()??"");
            StorageHelper().setUserName(value.data?.user?.name.toString()??"");
            StorageHelper().setProfileImage(value.data?.user?.profilePic.toString()??"");
            StorageHelper().setUserRef(value.data?.user?.referralNumber.toString()??"");
            StorageHelper().setRefBy(value.data?.user?.refferedBy.toString()??"");
            emit(SocialAppleSignInLoaded(value));
            Navigator.pushNamedAndRemoveUntil(context, RouteName.syncWatchData, (route) => false);
            toastMessage(value.message ??"");
          } else {
            printValue(tag: 'Apple signIn success:', 'False');
            await auth.signOut();
            toastMessage(AppString.somethingWentWrong);
            emit(SocialAppleSignInError());
          }
        }).onError((error, stackTrace) async {
          await auth.signOut();
          printValue(tag: 'Apple signIn onError:', error.toString());
          emit(SocialAppleSignInError());
        });


      } catch (e) {
        printValue(tag: 'Apple signIn catch error:', e.toString());
        emit(SocialAppleSignInError());
      }
    }
  }

}
