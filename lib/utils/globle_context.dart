import 'package:flutter/material.dart';





// var globalSize = MediaQuery.of(navigatorKey.currentContext!).size;
// var context = navigatorKey.currentContext!;

extension MediaQueryExtension on BuildContext {
  Size get globalSize => MediaQuery.of(this).size;
}


