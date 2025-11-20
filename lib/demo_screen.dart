// import 'dart:async';
//
// import 'package:alarm/alarm.dart';
// import 'package:flutter/material.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
// // Initialize alarm package
//   await Alarm.init();
//   runApp(AlarmApp());
// }
//
// class AlarmApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Periodic Alarm App',
//       theme: ThemeData(
//         brightness: Brightness.light,
//         primaryColor: Colors.black,
//         scaffoldBackgroundColor: Colors.white,
//         fontFamily: 'Inter',
//         textTheme: TextTheme(
//           displayLarge: TextStyle(
//               fontSize: 48,
//               fontWeight: FontWeight.w700,
//               color: Colors.black),
//           bodyLarge: TextStyle(
//               fontSize: 16,
//               color: Color(0xFF6b7280)), // neutral gray
//           labelLarge: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//               color: Colors.white),
//         ),
//       ),
//       home: AlarmHomePage(),
//     );
//   }
// }
//
// class AlarmHomePage extends StatefulWidget {
//   @override
//   _AlarmHomePageState createState() => _AlarmHomePageState();
// }
//
// class _AlarmHomePageState extends State<AlarmHomePage> {
//   Timer? _timer;
//   bool _isRunning = false;
//   int _alarmId = 0;
//
//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }
//
//   Future<void> _ringAlarm() async {
//     final alarmSettings = AlarmSettings(
//       id: 42,
//       dateTime: dateTime,
//       assetAudioPath: 'assets/alarm.mp3',
//       loopAudio: true,
//       vibrate: true,
//       warningNotificationOnKill: Platform.isIOS,
//       androidFullScreenIntent: true,
//       volumeSettings: VolumeSettings.fade(
//         volume: 0.8,
//         fadeDuration: Duration(seconds: 5),
//         volumeEnforced: true,
//       ),
//       notificationSettings: const NotificationSettings(
//         title: 'This is the title',
//         body: 'This is the body',
//         stopButton: 'Stop the alarm',
//         icon: 'notification_icon',
//         iconColor: Color(0xff862778),
//       ),
//     );
//   }
// //   Future<void> _ringAlarm() async {
// // // Cancel any existing alarms with this alarmId
// //     await Alarm.stop(_alarmId);
// // // Schedule an alarm to ring immediately with vibration, sound, and notification
// //     await Alarm.ring(
// //       alarmSettings: AlarmSettings(
// //         id: _alarmId,
// //         loopAudio: false,
// //         vibrate: true,
// //         stopOnNotificationOpen: true,
// //         ringtonePath: null, // default ringtone
// //         title: 'Periodic Alarm',
// //         body: 'This alarm rings every 5 seconds',
// //         scheduleDateTime: DateTime.now().add(Duration(seconds: 1)),
// //         wakeUpScreen: true,
// //       ),
// //     );
// //
// //
// //     setState(() {
// //       _alarmId++;
// //       if (_alarmId > 10000) _alarmId = 0; // prevent overflow
// //     });
// //   }
//
//   void _startPeriodicAlarm() {
//     if (_isRunning) return;
//     _ringAlarm(); // immediately ring first
//     _timer = Timer.periodic(Duration(seconds: 5), (_) {
//       _ringAlarm();
//     });
//     setState(() {
//       _isRunning = true;
//     });
//   }
//
//   void _stopPeriodicAlarm() {
//     _timer?.cancel();
//     setState(() {
//       _isRunning = false;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Periodic Alarm Every 5 Seconds',
//             style: theme.textTheme.headline6?.copyWith(color: Colors.white)),
//         backgroundColor: Colors.black,
//         centerTitle: true,
//         elevation: 2,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
//         child: Center(
//           child: ConstrainedBox(
//             constraints: BoxConstraints(maxWidth: 700),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Text(
//                   'Periodic Alarm Demo',
//                   style: theme.textTheme.headline1,
//                   textAlign: TextAlign.center,
//                 ),
//                 SizedBox(height: 24),
//                 Text(
//                   'This app rings an alarm sound every 5 seconds using the alarm package (v5.1.4).',
//                   style: theme.textTheme.bodyText1,
//                   textAlign: TextAlign.center,
//                 ),
//                 SizedBox(height: 40),
//                 ElevatedButton(
//                   onPressed: _isRunning ? _stopPeriodicAlarm : _startPeriodicAlarm,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.black,
//                     padding: EdgeInsets.symmetric(horizontal: 36, vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     elevation: 4,
//                   ),
//                   child: Text(
//                     _isRunning ? 'Stop Alarm' : 'Start Alarm',
//                     style: theme.textTheme.labelLarge,
//                   ),
//                 ),
//                 SizedBox(height: 48),
//                 Card(
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12)),
//                   elevation: 3,
//                   child: Padding(
//                     padding: const EdgeInsets.all(24),
//                     child: Text(
//                       'Press "Start Alarm" to begin ringing an alarm every 5 seconds. Press "Stop Alarm" to stop.',
//                       style: theme.textTheme.bodyText1,
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }







