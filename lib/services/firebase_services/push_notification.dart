import 'dart:convert';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class PushNotification {
  Future<bool> requestPermission() async {
    // NotificationSettings settings = await messaging.requestPermission();
    NotificationSettings settings = await FirebaseMessaging.instance.requestPermission();
    if (settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional) {
      debugPrint('Notification permission granted.');
      StorageHelper().setNotificationPermission(value: true);
      return true;
    } else {
      debugPrint('Notification permission denied. Opening app settings...');
      StorageHelper().setNotificationPermission(value: false);
      return false;
    }
  }

  final _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  final _androidChannel = const AndroidNotificationChannel(
    'centavizer', // id
    'Centavizer Notifications', // title
    importance: Importance.max,
  );

  Future<String> getDeviceToken() async {
    try{
      String fcmToken = "not have token";
      if (Platform.isIOS) {
        String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
        if (apnsToken != null) {
          fcmToken = await FirebaseMessaging.instance.getToken()??"";
        } else {
          await Future<void>.delayed(const Duration(seconds: 1));
          apnsToken = await FirebaseMessaging.instance.getAPNSToken();
          if (apnsToken != null) {
            fcmToken = await FirebaseMessaging.instance.getToken()??"";
          }
        }
      } else {
        fcmToken = await FirebaseMessaging.instance.getToken()??"";
      }
      print('FCM TOKEN IS: ${fcmToken}');
      return fcmToken;
    }catch (e){
      return "not have token";
    }
  }

  NotificationHandler() {
    _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_androidChannel);
  }

  Future<void> init(BuildContext context) async {
    _initFcm(context);
    if (context.mounted) await _initLocalNotifications(context);
  }

  void _initFcm(BuildContext context) {
    FirebaseMessaging.instance.getInitialMessage().then((message) {

      final data = message?.data;
      final notification = message?.notification;
      // print("TAP: title ========> ${notification?.title}, body ========> ${notification?.body}, data ==========> $data");

      if (message != null && context.mounted) {
        _onTapNotification(context, message.data);
      }
    });
    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      if (context.mounted) _onTapNotification(context, event.data);
    });
    if (Platform.isAndroid) {
      FirebaseMessaging.onMessage.listen((event) {
        print('🔔 Foreground message received title:=======> ${event.notification?.title}');
        print('🔔 Foreground message received body:=======> ${event.notification?.body}');
        showLocalNotification(event);
      });
    }
  }

  Future<void> _initLocalNotifications(BuildContext context) async {
    _flutterLocalNotificationsPlugin.initialize(
      const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          )),
      onDidReceiveNotificationResponse: (response) {
        if (response.payload != null) {
          _onTapNotification(context, jsonDecode(response.payload!));
        }
      },
    );
  }

  void showLocalNotification(RemoteMessage event) async{
    final notification = event.notification;
    final data = event.data;
    final title = notification?.title;
    final body = notification?.body;

    if (title != null && body != null) {
      _flutterLocalNotificationsPlugin.show(
          DateTime.now().microsecondsSinceEpoch ~/ 1000000,
          title,
          body,
          NotificationDetails(
              android: AndroidNotificationDetails(
                _androidChannel.id,
                _androidChannel.name,
                importance: Importance.max,
                priority: Priority.high,
              )
          ),
          payload: jsonEncode(data));



      // Get.put(HomeApiService());
      // final myBookingController = Get.put(AllBookingController());
      // await myBookingController.getAllNotificationHitList();
      // Get.offAllNamed(AppRoutes.allBookingScreen);

      // final controller = Get.put(HomeController());
      // controller.getAllNotificationHitList();


    }
  }

//
  static void _onTapNotification (BuildContext context, Map<String, dynamic> data){
    printValue(tag: "This is notification Data:", data.toString());
    printValue(tag: "This is notification Data title:", data["title"].toString());
    printValue(tag: "This is notification Data type:", data["type"].toString());
    var id = data['id'].toString()??"";
    switch (data['type']) {
      case "challenge":
        Navigator.pushNamed(
          context,
          RouteName.challengeDetail,
          arguments: {"id": id},
        );
        // String messageNotification = data['messageNotification'];
        // Map<String, dynamic> notificationJson = jsonDecode(messageNotification);
        // UserRequestDataModal? bookingModel = UserRequestDataModal.fromJson(notificationJson);
        // printValue(tag: "bookingModel++id:",bookingModel.sId);
        // print("notificationJson========>${notificationJson}");
        break;
      case "reward":
        Navigator.pushNamed(
            navigatorKey.currentContext!,
            RouteName.bottomBarTabs,
            arguments: {"id": id});
        break;

      default:
        Navigator.pushNamedAndRemoveUntil(context, RouteName.bottomBarTabs, (route) => false);
    }

    if(data['type'] == "3") {
      print('on Tap cancel or reject notification');
    }
  }
}






// static void apiCallInOpenAndTerminateState (Map<String, dynamic> data) {
  //   printValue(tag: 'Notification Response========>', data);
  //   try{
  //     // NotificationResponseModel? notificationResponseModel = NotificationResponseModel.fromJson(data);
  //     // if(notificationResponseModel.type == "chat"){
  //     //   navigatorKey.currentContext!.read<GetChatRoomsCubit>().getChatRooms(showLoading: false);
  //     // } else if(notificationResponseModel.type == "matched"){
  //     //   Navigator.pushNamed(navigatorKey.currentContext!, RouteName.matchScreen,
  //     //       arguments: {"notificationResponseModel": notificationResponseModel});
  //     // }
  //   }catch (err){
  //     printValue(tag: 'apiCallInOpenAndTerminateState Error=======>', err);
  //   }
  // }

// }












// class PushNotification {
//   PushNotification._();
//   static final PushNotification pushNotification = PushNotification._();
//
//   factory PushNotification() {
//     return pushNotification;
//   }
//
//   final FirebaseMessaging messaging = FirebaseMessaging.instance;
//   final List<AndroidNotificationChannel> channels = [
//     const AndroidNotificationChannel(
//       'Challenge',
//       'Challenge Alert',
//       importance: Importance.max,
//       showBadge: true,
//       playSound: true,
//       enableVibration: true,
//     ),
//     const AndroidNotificationChannel(
//       'Reward',
//       'Reward Alerts',
//       importance: Importance.defaultImportance,
//       showBadge: true,
//       playSound: false,
//       sound: RawResourceAndroidNotificationSound('slow_spring_board'),
//     ),
//     const AndroidNotificationChannel(
//       'updates',
//       'App Updates',
//       importance: Importance.high,
//       playSound: true,
//       enableVibration: false,
//     ),
//   ];
//
//   void requestPermission() async {
//     final NotificationSettings settings = await messaging.requestPermission();
//     if (kDebugMode) {
//       print('Permission status: ${settings.authorizationStatus}');
//     }
//   }
//
//   Future<String> getDeviceToken() async {
//     try {
//       String? fcmToken = await messaging.getToken();
//       return fcmToken ?? "not have token";
//     } catch (e) {
//       return "not have token";
//     }
//   }
//
//   Future<void> initLocalNotification() async {
//     final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//     FlutterLocalNotificationsPlugin();
//
//     // Initialize all channels
//     for (final channel in channels) {
//       await flutterLocalNotificationsPlugin
//           .resolvePlatformSpecificImplementation<
//           AndroidFlutterLocalNotificationsPlugin>()
//           ?.createNotificationChannel(channel);
//     }
//
//     const AndroidInitializationSettings initializationSettingsAndroid =
//     AndroidInitializationSettings('notification_icon');
//     const DarwinInitializationSettings initializationSettingsIOS =
//     DarwinInitializationSettings();
//     const InitializationSettings initializationSettings =
//     InitializationSettings(
//       android: initializationSettingsAndroid,
//       iOS: initializationSettingsIOS,
//     );
//
//     await flutterLocalNotificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (NotificationResponse response) =>
//           _handleNotificationResponse(jsonDecode(response.payload!)),
//     );
//
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
//       final channelId = message.data['channel'] ?? 'general';
//       final channel = channels.firstWhere(
//             (c) => c.id == channelId,
//         orElse: () => channels.first,
//       );
//
//       final AndroidNotification? android = message.notification?.android;
//       final RemoteNotification? notification = message.notification;
//
//       if (notification != null && android != null) {
//         flutterLocalNotificationsPlugin.show(
//           Random().nextInt(100000),
//           notification.title,
//           notification.body,
//           NotificationDetails(
//             android: AndroidNotificationDetails(
//               channel.id,
//               channel.name,
//               channelDescription: channel.description,
//               icon: android.smallIcon,
//               priority: Priority.high,
//               importance: channel.importance,
//               playSound: channel.playSound,
//               enableVibration: channel.enableVibration,
//               vibrationPattern: channel.vibrationPattern,
//               sound: channel.sound,
//             ),
//             iOS: const DarwinNotificationDetails(
//               threadIdentifier: 'general',
//             ),
//           ),
//           payload: jsonEncode(message.data),
//         );
//       }
//     });
//
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {_handleNotificationResponse(message.data);});
//   }
//
//   void openFromTerminateState() async {
//     RemoteMessage? message = await messaging.getInitialMessage();
//     if (message != null) {
//       _handleNotificationResponse(message.data);
//     }
//   }
//
//   static void _handleNotificationResponse(Map<String, dynamic> data) {
//     if (kDebugMode) {
//       print('Notification payload: $data');
//     }
//     // Handle navigation based on data
//   }
// }