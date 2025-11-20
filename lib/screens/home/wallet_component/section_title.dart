import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

Widget buildSectionTitle(context, String title, {bool? seemore, bool? showMap, VoidCallback? onMapTap}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Align(
      // alignment: Alignment.centerLeft,
      // child:
      Text(
          title,
          style: const TextStyle(
              fontSize: FontHelper.size_16,
              color: ColorHelper.blackColor,
              fontWeight: FontHelper.bold)
      ),

      // SizedBox(width: DimensHelper.dimens_40),

      Row(
        children: [
          if(showMap == true && onMapTap != null)
            GestureDetector(
              onTap: onMapTap,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_8, vertical: DimensHelper.dimens_4),
                decoration: BoxDecoration(
                  color: ColorHelper.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(DimensHelper.dimens_6),
                  border: Border.all(color: ColorHelper.primaryColor, width: 1),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.map_outlined,
                      color: ColorHelper.primaryColor,
                      size: FontHelper.size_16,
                    ),
                    SizedBox(width: DimensHelper.dimens_4),
                    Text(
                      "Map",
                      style: TextStyle(
                        color: ColorHelper.primaryColor,
                        fontSize: FontHelper.size_12,
                        fontWeight: FontHelper.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if(showMap == true && seemore == true)
            const SizedBox(width: DimensHelper.dimens_8),
          if(seemore == true)
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, RouteName.giftCardScreen, arguments: true),
              child: const Text("${AppString.seeMore} >",
                  style: TextStyle(color: ColorHelper.primaryColor,
                      fontSize: FontHelper.size_16,
                      fontWeight: FontHelper.bold,
                      decoration: TextDecoration.underline,
                      decorationColor: ColorHelper.primaryColor)),
            ),
        ],
      ),
    ],
  );
}