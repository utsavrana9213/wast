import 'package:centavizers/utils/globle_export_file.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String accessToken = "";
  bool appInternet = false;


  _buildNavigator () async {
    bool isLogin = StorageHelper().getIsFirstLaunch();
    if (isLogin){
      Navigator.pushNamedAndRemoveUntil(context, RouteName.bottomBarTabs, (route) => false);
    }else {
      await GoogleSignIn().signOut();
      await FirebaseAuth.instance.signOut();
      Navigator.pushNamedAndRemoveUntil(context, RouteName.onboardingRoute, (route) => false);
    }
  }

  deviceData () async {
    try { await UserAuthenticationApis().getId(); } catch (_) {}
    try { health.configure(); } catch (_) {}
    try { await requestInitialPermissions(); } catch (_) {}
    Future.delayed(const Duration(seconds: 2), () { _buildNavigator(); });
  }



  @override
  void initState() {
    deviceData();
    super.initState();
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorHelper.whiteColor,
      body:
      Center(
        child: buildSplashImage(),
        // child: Image.asset(
        //   AppImages.splashImage,
        //   width: double.infinity,
        // ),
      ),
    );
  }
}


buildSplashImage(){
  return LayoutBuilder(
    builder: (context, constraints) {
      final double maxWidth = constraints.maxWidth;
      final bool isNarrow = maxWidth < 360;
      final double logoSize = isNarrow ? DimensHelper.dimens_44 : DimensHelper.dimens_60;
      final double gap = isNarrow ? DimensHelper.dimens_6 : DimensHelper.dimens_10;
      final double fontSize = isNarrow ? FontHelper.size_28 : FontHelper.size_40;

      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          customAssetImage(
            imgName: AppImages.appLogoIcons,
            height: logoSize,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
            ),
          ),
          SizedBox(width: gap),
          Flexible(
            child: Text(
              AppString.appName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: ColorHelper.primaryColor,
                fontWeight: FontHelper.bold,
                fontSize: fontSize,
              ),
            ),
          ),
        ],
      );
    },
  );
}