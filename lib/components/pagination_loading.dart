// import 'package:dealshaq/app_language/string_helper.dart';
// import 'package:dealshaq/helpers/color_helper.dart';
// import 'package:dealshaq/helpers/font_helper.dart';
// import 'package:flutter/cupertino.dart';
// import '../helpers/dimens_helper.dart';
// import '../models/pagination_model.dart';
// import '../utils/loading_indicator.dart';
//
// Widget paginationStatus (PaginationModel paginationModel, BuildContext context) {
//   final stringHelper = StringHelper.of(context)!;
//
//   if(paginationModel.loadingMore == true){
//     return SizedBox(height: DimensHelper.dimens_40,width: DimensHelper.dimens_40, child: cirProIndicator(DimensHelper.dimens_30, color: ColorHelper.primaryColor, ));
//
//   }else if (paginationModel.errorDuringLoadingMore == true){
//     return  Text(stringHelper.somethingWentWrong,
//       style: const TextStyle(color: ColorHelper.blackColor, fontWeight: FontHelper.regular, fontSize: FontHelper.size_16));
//
//   }else if(paginationModel.fetchedAll == true){
//     return const SizedBox();
//     /*return Text(stringHelper.noMore,
//       style: const TextStyle(color: ColorHelper.blackColor,
//           fontWeight: FontHelper.regular, fontSize: FontHelper.size_16),);*/
//
//
//   } else {
//     return const SizedBox();
//   }
// }