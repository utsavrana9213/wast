import 'package:centavizers/cubits/gift_card/gift_card_cubit.dart';
import 'package:flutter/material.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:centavizers/services/health_service/health_background_service.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final navigatorContext = navigatorKey.currentContext;


@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {}


final health = Health();
final appLinks = AppLinks();



 mainCommon() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageHelper().init();
  // Initialize device info
  await UserAuthenticationApis().getId();
  StorageHelper().setDeviceType(Platform.isIOS ? 'iOS' : 'Android');
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Firebase.initializeApp();
  // iOS notification permission
  await FirebaseMessaging.instance.requestPermission();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  // Foreground display options (iOS)
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
  
  // Initialize background health sync service
  if (Platform.isAndroid) {
    await HealthBackgroundService.initialize();
    await HealthBackgroundService.registerPeriodicHealthSync();
  }
  runApp(const MyApp());
}




class MyApp extends StatefulWidget {

  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  late PushNotification pushNotification;
  @override
  void initState() {
    pushNotification = PushNotification();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      pushNotification.init(context);
      pushNotification.requestPermission();
    });
    super.initState();
  }


  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus &&
            currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus!.unfocus();
        }
      },

      child: Sizer(
        builder: (context, orientation, screenType) {
        // builder: (BuildContext context, Orientation orientation, DeviceType deviceType) {
          return MultiBlocProvider(providers: [
              BlocProvider(create: (BuildContext context) => StorageCubit()),
              BlocProvider(create: (BuildContext context) => GraphCubit()),
              BlocProvider(create: (BuildContext context) => BarChartCubit()),
              BlocProvider(create: (BuildContext context) => LastApiCallCubit()),
              BlocProvider(create: (BuildContext context) => UpcomingChallengesCubit()),
              BlocProvider(create: (BuildContext context) => ChallengesCubit()),
              BlocProvider(create: (BuildContext context) => JoinChallengesCubit()),
              BlocProvider(create: (BuildContext context) => HealthCubit()..initialize(context)),
              BlocProvider(create: (BuildContext context) => GetHealthDateCubit()),
              BlocProvider(create: (BuildContext context) => RewardsCubit()),
              BlocProvider(create: (BuildContext context) => DistributedRewardsCubit()),
              BlocProvider(create: (BuildContext context) => TotalNotifyCountCubit()),
              BlocProvider(create: (BuildContext context) => GiftCardCubit()),

            ],
            child:
            MaterialApp(
              title: "Centavizer",
              // showPerformanceOverlay: true,
              navigatorKey: navigatorKey,
              debugShowCheckedModeBanner: false,
              theme: _buildTheme(),
               initialRoute: RouteName.splash,
               onGenerateRoute: Routes.onGenerateRoute,
              // home: HealthSyncScreen(),
            )
          );
        },),
    );
  }



  _buildTheme(){
    return ThemeData(
      textTheme: GoogleFonts.beVietnamProTextTheme(),
      appBarTheme: const AppBarTheme(color:Colors.white,elevation: 0.0),
      bottomSheetTheme: const BottomSheetThemeData(backgroundColor: ColorHelper.primaryColor),
      colorScheme: ColorScheme.fromSeed(
          background: ColorHelper.whiteColor,
          surface: ColorHelper.whiteColor,
          surfaceTint: ColorHelper.whiteColor,
          seedColor: ColorHelper.primaryColor),
      primaryColor: const Color(0xFF6366F1),
      useMaterial3: true,
    );
  }
}



//     <string>your.task.identifier.here</string>