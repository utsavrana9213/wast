

import 'package:cached_network_image/cached_network_image.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

Widget networkImage(
    {required String url, BoxFit? boxFit}) {
  return CachedNetworkImage(
    width: double.infinity,
    height: double.infinity,
    imageUrl: url.contains('https://')?url:"${ApiConstant.imageUrlBaseUrl}$url",
    matchTextDirection: true,
    fit:boxFit??BoxFit.fill,
    placeholder: (context, String val) {
      return Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(shape: BoxShape.circle),
        child: const Center(
          child: CupertinoActivityIndicator(color: ColorHelper.greyColor,),
        ),
      );
    },
    errorWidget: (BuildContext context, String message, dynamic obj) {
      return const Center(
          child: Icon(
            Icons.image,
            color: ColorHelper.grey300,
            size: DimensHelper.dimens_50
          ));
    },
  );
}