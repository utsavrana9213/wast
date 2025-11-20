import 'package:cached_network_image/cached_network_image.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:svg_flutter/svg_flutter.dart';

Widget showPickedFile({required String image, double? width, double? height}) {
  return ClipRRect(
    borderRadius: const BorderRadius.all(Radius.circular(15)),
    child: Image.file(
      File(image),
      fit: BoxFit.cover,
      height: height ?? DimensHelper.dimens_20,
      width: width ??  DimensHelper.dimens_20,
    ),
  );
}

Widget customAssetImage(
    {String? imgName,
      double? height,
      double? width,
      Color? bgColor,
      decoration,onTap,
      BoxFit? boxFit}) =>
    InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        width: width ?? width,
        decoration: decoration ?? BoxDecoration(shape: BoxShape.circle, color: bgColor ?? Colors.transparent),
        child: Image.asset(
            imgName!,
            fit: boxFit
        ),
      ),
    );

Widget customSVGAssetImage(
    {String? imgName,
      double? height,
      double? width,
      Color? bgColor,
      BoxFit? boxFit}) =>
    Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
          shape: BoxShape.circle, color: bgColor ?? Colors.transparent),
      child: Image.asset(
        imgName ?? "",
        fit: boxFit ?? BoxFit.fill,
      ),
    );

Widget roundedNetworkImage(
    {String? imgUrl,
      double? height,
      double? width,
      Color? bgColor,
      errorImageWidget,
      double radius = 15}) =>
    Container(
      width: width,
      height: height,
      decoration: const BoxDecoration(
          shape: BoxShape.circle, color: ColorHelper.primaryColor),
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(radius)),
        child: CachedNetworkImage(
          imageUrl: imgUrl!,
          imageBuilder: (context, imageProvider) => Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
            ),
          ),
          placeholder: (context, url) => imageLoadingEffectCircular(),
          errorWidget: (context, url, error) => errorImageWidget ??  errorWidget(),
        ),
      ),
    );

Widget profileCacheImage ({width,height, imageUrl,boxFit}){
  return ClipRRect(
    borderRadius: BorderRadius.circular(DimensHelper.dimens_100),
    child: CachedNetworkImage(
      width: width ??  DimensHelper.dimens_20,
      height: height ?? DimensHelper.dimens_20,
      fit: boxFit ??  BoxFit.cover,
      imageUrl: imageUrl ?? '',
      progressIndicatorBuilder: (context, url, downloadProgress) =>
          CircularProgressIndicator(value: downloadProgress.progress,color: ColorHelper.primaryColor,),
      errorWidget: (context, url, error) =>  customAssetImage(
        bgColor: ColorHelper.whiteColor,
        imgName: AppImages.appLogoIcons,
        height: context.globalSize.height / DimensHelper.dimens_22,
      ),
    ),
  );
}


Widget customNetworkImage(
    {String? imgUrl,
      double? height,
      double? radius,
      double? width,
      BoxFit? fit,
      Widget? errorChildWidget,
      Widget? loadingWidget,
      Color? bgColor}) {
  if (imgUrl == null || imgUrl.isEmpty || imgUrl.toString().contains('null')) {
    return  Center(
      child: customAssetImage(
        bgColor: ColorHelper.whiteColor,
        imgName: AppImages.appLogoIcons,
        height: 10.0.h
      ),
    );
  }
  return  ClipRRect(
    borderRadius: BorderRadius.all(Radius.circular(radius??DimensHelper.dimens_8)),
    child:
    imgUrl.toLowerCase().endsWith(".svg") ?
    SvgPicture.network(
      imgUrl??"",
      height: height ?? DimensHelper.dimens_20,
      width: width ??  DimensHelper.dimens_20,
      fit: fit ?? BoxFit.contain,
      placeholderBuilder: (context) => const Center(child: CircularProgressIndicator()),
    ) :
    CachedNetworkImage(
      imageUrl: imgUrl??"",
      height: height ?? DimensHelper.dimens_20,
      width: width ??  DimensHelper.dimens_20,
      fit: fit ?? BoxFit.contain,
      progressIndicatorBuilder: (context, url, downloadProgress) => loadingWidget ?? CircularProgressIndicator(
          value: downloadProgress.progress,
          color: ColorHelper.primaryColor),
      errorWidget: (context, url, error) =>  customAssetImage(
        bgColor: ColorHelper.whiteColor,
        imgName: AppImages.appLogoIcons,
        height: context.globalSize.height / DimensHelper.dimens_22,
      ),
    ),
  );


}





    // CachedNetworkImage(
    //   imageUrl: imgUrl!,
    //   fit: fit,
    //   imageBuilder: (context, imageProvider) => Container(
    //     height: height ?? DimensHelper.dimens_20,
    //     width: width ??  DimensHelper.dimens_20,
    //     decoration: BoxDecoration(
    //       borderRadius: BorderRadius.circular(radius ?? 8),
    //       image: DecorationImage(
    //           image: imageProvider,
    //           fit: fit ?? BoxFit.cover,
    //       ),
    //     ),
    //   ),
    //   placeholder: (context, url) => imageLoadingEffect(),
    //   errorWidget: (context, url, error) => errorChildWidget ?? errorWidget(),
    // );

Widget errorWidget({double? size, double? height, double? width}) {
  return Container(
    height: height,
    width: width,
    padding: const EdgeInsets.all(DimensHelper.dimens_2),
    decoration: BoxDecoration(
        color: ColorHelper.primaryColor,
        borderRadius: BorderRadius.circular(DimensHelper.dimens_10)),
    child: // Image.asset(AppImages.userProfile)
    Icon(
      Icons.error_outline,
      size: size ?? 10.0
    ),
  );
}

Widget imageLoadingEffect({double? height, double? width, decoration}) {
  return SizedBox(
    height: height,
    width: width,
    child: Shimmer.fromColors(
      baseColor: Colors.black12,
      highlightColor: Colors.blue.shade50,
      child: Container(
        decoration: decoration ?? const BoxDecoration(shape: BoxShape.circle, color: Colors.white,),
        height: height ?? DimensHelper.dimens_20,
        width: width ??  DimensHelper.dimens_20,

      ),
    ),
  );
}

Widget imageLoadingEffectCircular({double? height, double? width}) {
  return Container(
    height: height,
    width: width,
    decoration:  const BoxDecoration(shape: BoxShape.circle),
    child: Shimmer.fromColors(
      baseColor: Colors.black12,
      highlightColor: Colors.black54,
      child: Container(
        height: height ?? DimensHelper.dimens_20,
        width: width ??  DimensHelper.dimens_20,
        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      ),
    ),
  );
}



// Widget backIconWidget({required Function onPress}) {
//   return IconButton(
//     onPressed: () {
//       onPress();
//     },
//     icon: Icon(
//       CupertinoIcons.back,
//       color: Theme.of(navigatorKey.currentContext!).iconTheme.color,
//     ),
//   );
// }
