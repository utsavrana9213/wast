import 'package:centavizers/cubits/target_goal/target_goal_cubit.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class CircularProgress extends StatelessWidget {
  const CircularProgress({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: context.globalSize.width/2.0,
          height: context.globalSize.height/DimensHelper.dimens_4,
          child: CustomPaint(
            painter: CircularSeekBarPainter(
              progress: 0.0,
              backgroundColor: ColorHelper.secondaryColor,
              progressColor: ColorHelper.primaryColor,
              strokeWidth: DimensHelper.dimens_20,
            ),
          ),
        ),
        containWidget(),

      ],
    );
  }
}

Widget containWidget(){

  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      customAssetImage(imgName:  AppImages.footIcon,
          bgColor: Colors.transparent,
          width: 4.0.h
      ),

      const  SizedBox(height: DimensHelper.dimens_26),

      customAssetImage(imgName:  AppImages.dot1,
          bgColor: Colors.transparent,
          width: 10.0.h
      ),

     const  SizedBox(height: DimensHelper.dimens_12),

      customAssetImage(imgName:  AppImages.dot2,
          bgColor: Colors.transparent,
          width: 6.0.h
      ),
      // Text("Of -,---"),
      const  SizedBox(height: DimensHelper.dimens_20),


    ],
  );
}


//-----Loaded data widget ----------


class CircularProgressLoaded extends StatelessWidget {
  final loadedData ;
  const CircularProgressLoaded({super.key, this.loadedData});

  @override
  Widget build(BuildContext context) {
    final steps = loadedData?.steps ?? 0;
    final goal = int.tryParse(context.watch<TargetGoalCubit>().goalValue.toString()) ?? 0;
    final progress = (steps / goal).clamp(0.0, 1.0);
    return Stack(
      alignment: Alignment.center,
      children: [
      //   customAssetImage(imgName:  AppImages.progressCircle,
      //   bgColor: Colors.transparent,
      //   width: context.globalSize.width/1.7,
      // ),
        SizedBox(
          width: context.globalSize.width/2.0,
          height: context.globalSize.height/DimensHelper.dimens_4,
          child: CustomPaint(
            painter: CircularSeekBarPainter(
              progress: progress,
              backgroundColor: ColorHelper.secondaryColor,
              progressColor: ColorHelper.primaryColor,
              strokeWidth: DimensHelper.dimens_20,
            ),
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            customAssetImage(imgName:  AppImages.footIcon,
                bgColor: Colors.transparent,
                width: 4.0.h
            ),

            const  SizedBox(height: DimensHelper.dimens_20),

            // customAssetImage(imgName:  AppImages.dot1,
            //     bgColor: Colors.transparent,
            //     width: 10.0.h
            // ),



            // Text(loadedData?.numericValue.toString()??'',
            //   style: const TextStyle(color: ColorHelper.blackColor,
            //       fontSize: FontHelper.size_20,
            //       fontWeight:FontHelper.medium2),),
            //


            Text("${loadedData?.steps??''}",
                style: const TextStyle(color: ColorHelper.blackColor,
                    fontSize: FontHelper.size_20,
                    fontWeight:FontHelper.medium2)
            ),


            // const  SizedBox(height: DimensHelper.dimens_20),

            // const  SizedBox(height: DimensHelper.dimens_12),

            // customAssetImage(imgName:  AppImages.dot2,
            //     bgColor: Colors.transparent,
            //     width: 6.0.h
            // ),

            Text("Of ${context.watch<TargetGoalCubit>().goalValue}",
              style: const TextStyle(color: ColorHelper.greyIcon2Color,
                  fontSize: FontHelper.size_16,
                  fontWeight:FontHelper.medium2),
                // loadedData?.steps.toString()??'',
              ),
            // const  SizedBox(height: DimensHelper.dimens_10),


          ],
        ),
      ],
    );
  }
}







class CircularSeekBarPainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;
  final double strokeWidth;

  CircularSeekBarPainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Define start and sweep angles for half-circle (gap at bottom)
    const startAngle = math.pi * 0.75;
    const sweepAngle = math.pi * 1.5;

    // Draw background arc
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      backgroundPaint,
    );

    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final progressSweep = sweepAngle * progress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      progressSweep,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(CircularSeekBarPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
