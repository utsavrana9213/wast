import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class AnimatedListView extends StatelessWidget {
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final IndexedWidgetBuilder separatorBuilder;

  const AnimatedListView({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    required this.separatorBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimationLimiter(
        child: ListView.separated(
          itemCount: itemCount,
          shrinkWrap: true,
          separatorBuilder: separatorBuilder,
          itemBuilder: (BuildContext context, int index) {
            return AnimationConfiguration.staggeredList(
              position: index,
              duration: const Duration(milliseconds: 400),
              child: SlideAnimation(
                verticalOffset: 300.0,
                child: FadeInAnimation(
                  child: itemBuilder(context, index),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
// class AnimatedListView extends StatelessWidget {
//   final int itemCount;
//   final IndexedWidgetBuilder itemBuilder;
//
//   const AnimatedListView({
//     super.key,
//     required this.itemCount,
//     required this.itemBuilder,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: AnimationLimiter(
//         child: ListView.builder(
//           itemCount: itemCount,
//           shrinkWrap: true,
//           itemBuilder: (BuildContext context, int index) {
//             return AnimationConfiguration.staggeredList(
//               position: index,
//               duration: const Duration(milliseconds: 400),
//               child: SlideAnimation(
//                 verticalOffset: 300.0,
//                 child: FadeInAnimation(
//                   child: itemBuilder(context, index),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }