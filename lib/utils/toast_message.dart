import 'package:centavizers/utils/app_images.dart';
import 'package:delightful_toast/delight_toast.dart';
import 'package:delightful_toast/toast/components/toast_card.dart';
import 'package:flutter/material.dart';
import '../main_common.dart';


void toastMessage (String message){
  DelightToastBar(
    autoDismiss: true,
    snackbarDuration: const Duration(seconds: 2),
    builder: (context) => ToastCard(
      leading: Image.asset(AppImages.appLogoIcons),
      title: Text(message,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
    ),
  ).show(navigatorKey.currentContext!);
}


//-----snack bar message -------

extension CustomSnackBarExtension on BuildContext {
  void showCustomSnackBar(String message) {
    final messenger = ScaffoldMessenger.of(this);
    final snackBar = SnackBar(
      content: Text(
        message,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(20),
      duration: const Duration(seconds: 4),
      backgroundColor: Colors.blueGrey[800],
      elevation: 0,
      action: SnackBarAction(
        label: 'OK',
        textColor: Colors.amber,
        onPressed: () => messenger.hideCurrentSnackBar(),
      ),
    );
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }
}