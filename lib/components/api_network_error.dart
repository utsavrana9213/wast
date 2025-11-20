// import 'package:flutter/material.dart';
// import '../app_language/string_helper.dart';
// import '../helpers/color_helper.dart';
// import '../helpers/dimens_helper.dart';
// import '../helpers/font_helper.dart';
// import '../utils/connectivity.dart';
// import '../utils/toast_message.dart';
// import 'app_buttons.dart';
//
// class ApiNetworkError extends StatelessWidget {
//   final String routeName;
//   const ApiNetworkError({super.key, required this.routeName});
//
//   @override
//   Widget build(BuildContext context) {
//     final stringHelper = StringHelper.of(context)!;
//
//     return Scaffold(
//       backgroundColor: ColorHelper.whiteColor,
//       body: Stack(
//         children: [
//           Center(child: Text(stringHelper.pleaseConnectYourInternet, style: const TextStyle(fontWeight: FontHelper.medium, color: ColorHelper.blackColor, fontSize: FontHelper.size_18),)),
//
//           Visibility(
//             visible: routeName != ""? true:false,
//             child: Positioned(
//                 bottom: DimensHelper.dimens_60,
//                 left: DimensHelper.dimens_20,
//                 right: DimensHelper.dimens_20,
//                 child: CommonButton(
//                     child: Text(stringHelper.retry, style: const TextStyle(color: ColorHelper.whiteColor, fontSize: FontHelper.size_18, fontWeight: FontHelper.bold),),
//                     onPress: ()async{
//                       bool isAvailableNetwork = await isNetworkAvailable();
//                       if(isAvailableNetwork){
//                         Navigator.popAndPushNamed(context, routeName);
//                       }else{
//                         toastMessage(stringHelper.connectYourInternet);
//                       }
//                     }
//                 )
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
