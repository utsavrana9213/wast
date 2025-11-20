import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

void showImageBottomSheet(BuildContext context, String imgUrl) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            decoration: BoxDecoration(
              color: ColorHelper.whiteColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              border: Border.all(color: ColorHelper.primaryColor, width: 0),
            ),
            child: Column(
              children: [
                // Top bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const BackButtonWidget(),
                      const Text(
                        "Image view",
                        style: TextStyle(color: ColorHelper.primaryColor),
                      ),
                      IconButton(
                        icon: const Icon(Icons.cancel, color: ColorHelper.redColor),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.all(DimensHelper.dimens_10),
                  child: InteractiveViewer(
                    minScale: 0.5,
                    maxScale: 4.0,
                    child: customNetworkImage(
                      imgUrl: imgUrl,
                      fit: BoxFit.contain,
                      bgColor: Colors.transparent,
                      width: double.maxFinite,
                      height: 500,
                      radius: 10.0,
                      loadingWidget: imageLoadingEffect(
                        decoration: BoxDecoration(
                          color: ColorHelper.whiteColor,
                          borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}


// void showImageDialog(context,String imgUrl) {
//   showGeneralDialog(barrierColor: Colors.black.withOpacity(0.5),
//       transitionBuilder: (context, a1, a2, widget) {
//         return Transform.scale(
//           scale: a1.value,
//           child: Opacity(
//             opacity: a1.value,
//             child: AlertDialog(
//               insetPadding: const EdgeInsets.only(
//                   bottom:  DimensHelper.dimens_200,
//                   top:  DimensHelper.dimens_100),
//               contentPadding: const EdgeInsets.all(DimensHelper.dimens_10),
//               titlePadding: EdgeInsets.zero,
//               shape: OutlineInputBorder(borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
//                 borderSide: const BorderSide(
//                   color: ColorHelper.primaryColor,
//                   width: 0.0,
//                 ),
//               ),
//               title: Row(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const BackButtonWidget(),
//                   const Text("Challenge Image",
//                     style: TextStyle(color: ColorHelper.primaryColor),),
//                   IconButton(
//                     icon: const Icon(Icons.cancel, color: ColorHelper.redColor),
//                     onPressed: () => Navigator.of(context).pop(),
//                   ),
//                 ],
//               ),
//               content: InteractiveViewer(
//                 minScale: 0.5,
//                 maxScale: 4.0,
//                 child: customNetworkImage(
//                   imgUrl: imgUrl,
//                   fit: BoxFit.fill,
//                   height: double.maxFinite,
//                   width: double.maxFinite,
//                   radius: 10.0,
//                   loadingWidget: imageLoadingEffect(
//                     decoration: BoxDecoration(
//                       color: ColorHelper.whiteColor,
//                       borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//       transitionDuration: const Duration(milliseconds: 200),
//       barrierDismissible: true,
//       barrierLabel: '',
//       context: context,
//       pageBuilder: (context, animation1, animation2) {
//         return const Text("");
//       }
//   );
// }