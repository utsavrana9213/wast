// import 'dart:async';
// import 'dart:io';
// import 'dart:ui';
// import 'package:device_info_plus/device_info_plus.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// Future<void> initializeService() async {
//   final service = FlutterBackgroundService();
//
//   /// OPTIONAL, using custom notification channel id
//   const AndroidNotificationChannel channel = AndroidNotificationChannel(
//     'my_foreground', // id
//     'MY FOREGROUND SERVICE', // title
//     description:
//     'This channel is used for important notifications.', // description
//     importance: Importance.low, // importance must be at low or higher level
//   );
//
//   final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
//
//   if (Platform.isIOS || Platform.isAndroid) {
//     await flutterLocalNotificationsPlugin.initialize(
//       const InitializationSettings(
//         iOS: DarwinInitializationSettings(),
//         android: AndroidInitializationSettings('ic_bg_service_small'),
//       ),
//     );
//   }
//
//   await flutterLocalNotificationsPlugin
//       .resolvePlatformSpecificImplementation<
//       AndroidFlutterLocalNotificationsPlugin>()
//       ?.createNotificationChannel(channel);
//
//   await service.configure(
//     androidConfiguration: AndroidConfiguration(
//       // this will be executed when app is in foreground or background in separated isolate
//       onStart: onStart,
//       // auto start service
//       autoStart: true,
//       isForegroundMode: true,
//
//       notificationChannelId: 'my_foreground',
//       initialNotificationTitle: 'AWESOME SERVICE',
//       initialNotificationContent: 'Initializing',
//       foregroundServiceNotificationId: 888,
//       foregroundServiceTypes: [AndroidForegroundType.location],
//     ),
//     iosConfiguration: IosConfiguration(
//       // auto start service
//       autoStart: true,
//
//       // this will be executed when app is in foreground in separated isolate
//       onForeground: onStart,
//       // you have to enable background fetch capability on xcode project
//       onBackground: onIosBackground,
//     ),
//   );
// }
//
// // to ensure this is executed
// // run app from xcode, then from xcode menu, select Simulate Background Fetch
//
// @pragma('vm:entry-point')
// Future<bool> onIosBackground(ServiceInstance service) async {
//   WidgetsFlutterBinding.ensureInitialized();
//   DartPluginRegistrant.ensureInitialized();
//   SharedPreferences preferences = await SharedPreferences.getInstance();
//   await preferences.reload();
//   final log = preferences.getStringList('log') ?? <String>[];
//   log.add(DateTime.now().toIso8601String());
//   await preferences.setStringList('log', log);
//   try {
//     Position position = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//     );
//     final locationLog = 'Lat: ${position.latitude}, Long: ${position.longitude}';
//     log.add(locationLog);
//     await preferences.setStringList('log', log);
//   } catch (e) {
//     debugPrint('Error fetching location:========>  $e');
//   }
//   return true;
// }
//
//
//
//
// @pragma('vm:entry-point')
// void onStart(ServiceInstance service) async {
//   DartPluginRegistrant.ensureInitialized();
//
//   SharedPreferences preferences = await SharedPreferences.getInstance();
//   await preferences.setString("hello", "world");
//
//   final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
//
//   if (service is AndroidServiceInstance) {
//     service.on('setAsForeground').listen((event) {
//       service.setAsForegroundService();
//     });
//
//     service.on('setAsBackground').listen((event) {
//       service.setAsBackgroundService();
//     });
//   }
//
//   service.on('stopService').listen((event) {
//     service.stopSelf();
//   });
//
//   // Define latitude and longitude variables here
//   double latitude = 0.0;
//   double longitude = 0.0;
//
//   // Check if location services are enabled
//   bool locationEnabled = await Geolocator.isLocationServiceEnabled();
//   if (!locationEnabled) {
//     debugPrint('Location services are disabled.');
//     return;
//   }
//
//   // Start periodic location updates
//   Timer.periodic(const Duration(seconds: 5), (timer) async {
//     if (service is AndroidServiceInstance) {
//       if (await service.isForegroundService()) {
//         // Fetch the current position (latitude and longitude)
//         try {
//           Position position = await Geolocator.getCurrentPosition(
//             desiredAccuracy: LocationAccuracy.high, // You can choose other accuracies too
//           );
//           latitude = position.latitude;
//           longitude = position.longitude;
//
//           // Show the notification with the latitude and longitude
//           flutterLocalNotificationsPlugin.show(
//             888,
//             'COOL SERVICE',
//             'Location: Lat: $latitude, Long: $longitude',
//             NotificationDetails(
//               android: AndroidNotificationDetails(
//                 'my_foreground',
//                 'MY FOREGROUND SERVICE',
//                 icon: 'ic_bg_service_small',
//                 ongoing: true,
//                 vibrationPattern: Int64List.fromList([0, 1000, 500, 1000]),
//               ),
//             ),
//           );
//
//           debugPrint('FLUTTER FOREGROUND SERVICE:=======>  ${DateTime.now()} | Lat: $latitude, Long: $longitude');
//
//           // Update the foreground notification with location info
//           service.setForegroundNotificationInfo(
//             title: "My App Service",
//             content: "Updated at ${DateTime.now()} | Lat: $latitude, Long: $longitude",
//           );
//         } catch (e) {
//           debugPrint('Error fetching location: $e');
//         }
//       }
//     }
//
//     // Log and update service state
//     debugPrint('FLUTTER BACKGROUND SERVICE:=======>  ${DateTime.now()} | Lat: $latitude, Long: $longitude');
//
//     final deviceInfo = DeviceInfoPlugin();
//     String? device;
//     if (Platform.isAndroid) {
//       final androidInfo = await deviceInfo.androidInfo;
//       device = androidInfo.model;
//     } else if (Platform.isIOS) {
//       final iosInfo = await deviceInfo.iosInfo;
//       device = iosInfo.model;
//     }
//
//     service.invoke(
//       'update',
//       {
//         "current_date": DateTime.now().toIso8601String(),
//         "device": device,
//         "latitude": latitude,
//         "longitude": longitude,
//       },
//     );
//   });
// }
//
//
//
//
//
//
//
// class TestApp extends StatefulWidget {
//   const TestApp({Key? key}) : super(key: key);
//
//   @override
//   State<TestApp> createState() => _TestAppState();
// }
//
// class _TestAppState extends State<TestApp> {
//   String text = "Stop Service";
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title: const Text('Service App'),
//         ),
//         body: Column(
//           children: [
//             StreamBuilder<Map<String, dynamic>?>(
//               stream: FlutterBackgroundService().on('update'),
//               builder: (context, snapshot) {
//                 if (!snapshot.hasData) {
//                   return const Center(
//                     child: CircularProgressIndicator(),
//                   );
//                 }
//
//                 final data = snapshot.data!;
//                 String? device = data["device"];
//                 DateTime? date = DateTime.tryParse(data["current_date"]);
//                 return Column(
//                   children: [
//                     Text(device ?? 'Unknown'),
//                     Text(date.toString()),
//                   ],
//                 );
//               },
//             ),
//             ElevatedButton(
//               child: const Text("Foreground Mode"),
//               onPressed: () =>
//                   FlutterBackgroundService().invoke("setAsForeground"),
//             ),
//             ElevatedButton(
//               child: const Text("Background Mode"),
//               onPressed: () =>
//                   FlutterBackgroundService().invoke("setAsBackground"),
//             ),
//             ElevatedButton(
//               child: Text(text),
//               onPressed: () async {
//                 final service = FlutterBackgroundService();
//                 var isRunning = await service.isRunning();
//                 isRunning
//                     ? service.invoke("stopService")
//                     : service.startService();
//
//                 setState(() {
//                   text = isRunning ? 'Start Service' : 'Stop Service';
//                 });
//               },
//             ),
//             const Expanded(
//               child: LogView(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class LogView extends StatefulWidget {
//   const LogView({Key? key}) : super(key: key);
//
//   @override
//   State<LogView> createState() => _LogViewState();
// }
//
// class _LogViewState extends State<LogView> {
//   late final Timer timer;
//   List<String> logs = [];
//
//   @override
//   void initState() {
//     super.initState();
//     timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
//       final SharedPreferences sp = await SharedPreferences.getInstance();
//       await sp.reload();
//       logs = sp.getStringList('log') ?? [];
//       if (mounted) {
//         setState(() {});
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     timer.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemCount: logs.length,
//       itemBuilder: (context, index) {
//         final log = logs.elementAt(index);
//         return Text(log);
//       },
//     );
//   }
// }
