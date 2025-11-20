import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';


class CountdownTimer extends StatefulWidget {
  final DateTime startDate;
  final DateTime endDate;

  const CountdownTimer({super.key, required this.startDate, required this.endDate});

  @override
  _CountdownTimerState createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  Duration duration = Duration.zero;
  Timer? timer;
  bool isStarted = false;
  DateTime now = DateTime.now();


  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    final now = DateTime.now();
    if (now.isBefore(widget.startDate)) {
      final timeUntilStart = widget.startDate.difference(now);
      setState(() {
        duration = timeUntilStart;
      });

      timer = Timer.periodic(const Duration(seconds: 1), (_) => updateTimeUntilStart());
    } else {
      final timeUntilEnd = widget.endDate.difference(now);
      setState(() {
        duration = timeUntilEnd;
      });

      timer = Timer.periodic(const Duration(seconds: 1), (_) => updateTime());
    }
  }

  void updateTime() {
    setState(() {
      duration = widget.endDate.difference(DateTime.now());
      if (duration.inSeconds <= 0) {
        timer?.cancel();  // Stop the timer when it reaches zero
      }
    });
  }

  void updateTimeUntilStart() {
    setState(() {
      final now = DateTime.now();
      duration = widget.startDate.difference(now);
      if (duration.inSeconds <= 0) {
        timer?.cancel();
        startTimer();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return  buildTime();
  }

  Widget buildTime() {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    return Container(
      decoration: BoxDecoration(
        color: ColorHelper.primaryColor.withOpacity(0.1),
        border: const Border(
          bottom: BorderSide(color: ColorHelper.greyIcon2Color),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildExpired("Expired In :"),
          buildTimeColumn(hours, "Hr"),
          buildTimeColumn(minutes, "Min"),
          buildTimeColumn(seconds, "Sec", isLast: true),
        ],
      ),
    );
  }

  Widget buildTimeColumn(String time, String label, {bool isLast = false}) {
    return Row(
      children: [
        buildDigit(time[0]),
        buildDigit(time[1]),
        buildDigit(" $label"),
        if (!isLast) buildTimeSeparator(),

      ],
    );
  }

  Widget buildDigit(String digit) {
    return ClipRect(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 600),
        switchInCurve: Curves.easeOutExpo,
        switchOutCurve: Curves.easeInExpo,
        transitionBuilder: (Widget child, Animation<double> animation) {
          return Stack(
            children: [
              SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, -1),
                  end: const Offset(0, 1),
                ).animate(CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                )),
                child: FadeTransition(
                  opacity: animation,
                  child: child,
                ),
              ),
              SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, -1),
                  end: const Offset(0, 0),
                ).animate(CurvedAnimation(
                  parent: animation,
                  curve: Curves.bounceIn,
                )),
                child: FadeTransition(
                  opacity: animation,
                  child: child,
                ),
              ),
            ],
          );
        },
        child: Text(
          digit,
          key: ValueKey<String>(digit),
          style: const TextStyle(
              color: ColorHelper.primaryColor,
              fontWeight: FontHelper.bold,
              fontSize: FontHelper.size_14),
        ),
      ),
    );
  }

  Widget buildLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    );
  }


  Widget _buildExpired(String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal:  DimensHelper.dimens_16),
      child: Text(
        value,
        style: const   TextStyle(
            color: ColorHelper.greyColor,
            fontWeight: FontHelper.regular,
            fontSize: FontHelper.size_14),
        textAlign: TextAlign.start,
      ),
    );
  }

  Widget buildTimeSeparator() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: DimensHelper.dimens_8),
      child: Text(
        ":",
        style: TextStyle(
          color: Colors.black,
          fontSize: 20,
        ),
      ),
    );
  }
}
