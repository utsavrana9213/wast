// import 'dart:math' as math;
// import 'package:dealshaq/helpers/color_helper.dart';
// import 'package:dealshaq/helpers/dimens_helper.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
//
// class ArcWidget extends StatelessWidget {
//   const ArcWidget({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return CustomPaint(
//       painter: MyPainter(),
//       size: const Size(200, 300),
//     );
//   }
// }
//
//
// // This is the Painter class
// class MyPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     Paint paint = Paint()..color = ColorHelper.primaryColor;
//
//     // Adjust the Rect to center properly and change the starting angle and sweep angle
//     canvas.drawArc(
//       Rect.fromCenter(
//         center: Offset(size.width, 0),
//         height: 140,
//         width: 450,
//       ),
//       0, // Start angle (0 radians)
//       math.pi, // Sweep angle (half circle)
//       false, // Use stroke instead of fill
//       paint,
//     );
//   }
//
//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }