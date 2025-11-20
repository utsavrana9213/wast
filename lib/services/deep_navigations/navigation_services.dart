import 'package:centavizers/utils/globle_export_file.dart';

deepLinkMainFunction () {
  appLinks.uriLinkStream.listen((uri)  {
    List<String> pathSegments = uri.pathSegments;
    if (pathSegments.isNotEmpty) {
      String mainPath = pathSegments.first;
      String id = (pathSegments.length > 1) ? pathSegments[1] : "";
      bool challenge = mainPath.contains("challenge");
      bool wallet = mainPath.contains("wallet");

      if(challenge){
        navigationService(pathName : "challenge_details", ids: id);
      }else if(wallet){
        navigationService(pathName : "wallet", ids: id);
      }
    }



    // String? id = uri.queryParameters['id']??"";
    // bool? challenge = uri.toString().contains("challenge")??false;
    // bool? wallet = uri.toString().contains("wallet")??false;
    // bool isReferral = uri.toString().contains("referral");
    // if (isReferral && id.isNotEmpty) {
    //   navigationService(pathName: "signup", ids: id);
    // }
    //  if(challenge){
    //   navigationService(pathName : "challenge_details", ids: id);
    // }else if(wallet){
    //   navigationService(pathName : "wallet", ids: id);
    // }
  });
}




 navigationService ({String? pathName, ids})  {
  try{
    if(pathName == "challenge_details") {
      return  Navigator.pushNamed(navigatorKey.currentContext!, RouteName.challengeDetail, arguments: {"id": ids ?? "", "activeState": ""});
    }

    else  if(pathName == "wallet") {
      return  Navigator.pushNamed(
        navigatorKey.currentContext!,
          RouteName.wallet,
          // arguments: {"id": ids ?? ""},
        );
    }
    // else if (pathName == "signup") {
    //   return Navigator.pushNamedAndRemoveUntil(
    //     navigatorKey.currentContext!,
    //     RouteName.logIn, (route) => false,
    //     arguments: {"id": ids ?? ""},
    //   );
    // }
    else{
      Navigator.pushNamed(navigatorKey.currentContext!, RouteName.splash);
    }
  }
  catch(e){
    // const androidStoreUrl = 'https://play.google.com/store/apps/details?id=com.your.package';
    // const iosStoreUrl = 'https://apps.apple.com/app/id123456789';
    // if (Platform.isAndroid) {
    //   await launchUrl(Uri.parse(androidStoreUrl));
    // } else if (Platform.isIOS) {
    //   await launchUrl(Uri.parse(iosStoreUrl));
    // }
  }
}


