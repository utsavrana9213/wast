// import 'package:flutter/material.dart';
// import '../helpers/color_helper.dart';
// import '../helpers/dimens_helper.dart';
// import '../helpers/font_helper.dart';
//
//
// class SettingListTile extends StatelessWidget {
//   final String title, iconPath;
//   final VoidCallback onTap;
//   const SettingListTile({super.key, required this.iconPath, required this.onTap, required this.title});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         ListTile(
//           contentPadding: EdgeInsets.zero,
//           onTap: onTap,
//           leading: Image.asset(iconPath, height: DimensHelper.dimens_22,width: DimensHelper.dimens_22, color: ColorHelper.primaryColor,),
//           title: Text(title, style: const TextStyle(color: ColorHelper.blackColor, fontWeight: FontHelper.regular, fontSize: FontHelper.size_18),),
//         ),
//
//         Container(height: DimensHelper.dimens_1,color: ColorHelper.grey300,)
//       ],
//     );
//   }
// }
