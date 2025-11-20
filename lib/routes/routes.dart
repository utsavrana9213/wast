import 'package:centavizers/cubits/gift_card/gift_card_cubit.dart';
import 'package:centavizers/cubits/manage_notification/get_manage_notification/get_update_notification_cubit.dart';
import 'package:centavizers/cubits/manage_notification/update_notification/update_notification_cubit.dart';
import 'package:centavizers/cubits/target_goal/target_goal_cubit.dart';
import 'package:centavizers/screens/Location_Reward/redeem/distributed_offer_detail_screen.dart';
import 'package:centavizers/screens/Rewards/gift_card_screen.dart';
import 'package:centavizers/screens/Rewards/redeem/offer_voucher_screen.dart';
import 'package:centavizers/screens/auth_screen/verification_code.dart';
import 'package:centavizers/screens/home/all_upcoming_challenege.dart';
import 'package:centavizers/screens/home/wallet_component/single_near_by_reward.dart';
import '../screens/map_screen/rewards_map_screen.dart';
import 'package:centavizers/screens/on_boarding_screen.dart';
import 'package:centavizers/screens/sync_screen/sync_data_screen.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import '../components/common_webview_screen.dart';
import '../cubits/Stores/buy_store_offers_cubit.dart';
import '../cubits/Stores/store_cubit.dart';
import '../cubits/wallet/user_transection/user_transection_cubit.dart';
import '../models/wallet_model/store_listing_model.dart';
import '../screens/Rewards/store_details_screen.dart';
import '../screens/Rewards/store_listing_screen.dart';
import '../screens/Settings/about_centz_coins.dart';
import '../screens/Settings/change_password.dart';
import '../screens/Settings/edit_profile.dart';
import '../screens/Settings/faq_screen.dart';
import '../screens/Settings/help_and_support.dart';
import '../screens/Settings/manage_notification.dart';
import '../screens/Settings/static_content_page.dart';
import '../screens/Settings/transection_history.dart';
import '../screens/auth_screen/forgot_password.dart';
import '../screens/auth_screen/verification_code_for_forgot_password.dart';
import '../screens/auth_screen/reset_password.dart';
import '../screens/bottom_bar_tabs.dart';
import '../screens/home/notification_screen.dart';
import '../screens/no_route_found.dart';

class Routes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteName.splash:
        return MaterialPageRoute(builder: (context) => const SplashScreen());

      case RouteName.onboardingRoute:
        return PageTransition(type: PageTransitionType.rightToLeft,
            child: const OnBoardingScreen()
        );

      case RouteName.logIn:
        return PageTransition(type: PageTransitionType.rightToLeft, child: const LoginScreen());

      case RouteName.signUp:
        return PageTransition(type: PageTransitionType.rightToLeft, child: const SignUpScreen());

      case RouteName.verificationCode:
        final args = settings.arguments as Map<String, dynamic>;
        return PageTransition(type: PageTransitionType.rightToLeft, child: VerificationCode(args: args));

      case RouteName.verificationCodeForForgotPassword:
        final args = settings.arguments as Map<String, dynamic>;
        return PageTransition(type: PageTransitionType.rightToLeft, child: VerificationCodeForForgotPassword(args: args));

      case RouteName.forgotPassword:
        return PageTransition(type: PageTransitionType.rightToLeft, child: const ForgotPassword());

      case RouteName.resetPassword:
        final args = settings.arguments as Map<String, dynamic>;
        return PageTransition(type: PageTransitionType.rightToLeft, child: ResetPassword(args: args));

      case RouteName.changePassword:
        return PageTransition(type: PageTransitionType.rightToLeft, child: const ChangePassword());


      case RouteName.syncWatchData:
        return PageTransition(type: PageTransitionType.rightToLeft, child: const SyncDataScreen());

      case RouteName.challenge:
        return PageTransition(type: PageTransitionType.rightToLeft, child: const ChallengeScreen());



      case RouteName.challengeDetail:
    final args = settings.arguments as Map<String, dynamic>;
    var sId = args['id'].toString();
    var activeState = args['activeState'].toString();
        return PageTransition(
              type: PageTransitionType.rightToLeft,
              child: MultiBlocProvider(
                providers: [
                  BlocProvider(create: (BuildContext context) => ChallengesDetailsCubit()),
                  BlocProvider(create: (BuildContext context) => JoinNewChallengesCubit()),
                ],
               // child:  DummyLink()
               child: ChallengeDetail(sId : sId, activeState: activeState),
              )
          );


      case RouteName.notifications:
        return PageTransition(
            type: PageTransitionType.rightToLeft,
            child: BlocProvider(
                create: (BuildContext context) => GetNotificationLogCubit(),
                child: const NotificationScreen()
            )
        );

      case RouteName.allUpComingChallenge:
        return PageTransition(type: PageTransitionType.rightToLeft,
    child: BlocProvider(
    create: (BuildContext context) => UpcomingChallengesCubit()..getUpcomingChallengesData(),
    child: const AllChallengesPage()));

      case RouteName.manageNotification:
        return PageTransition(
            type: PageTransitionType.rightToLeft,
            child:
            MultiBlocProvider(providers: [
              // BlocProvider(create: (BuildContext context) => ManageNotificationCubit()),
              BlocProvider(create: (BuildContext context) => UpdateNotificationCubit()),
              BlocProvider(create: (BuildContext context) => GetNotificationCubit()),
            ],
                child: const ManageNotification())

        );

      case RouteName.transactionHistory:
        return PageTransition(
            type: PageTransitionType.rightToLeft,
            child:  MultiBlocProvider(providers: [
              BlocProvider(create: (BuildContext context) => TransectionCubit()..getTransectionData()),
              BlocProvider(create: (BuildContext context) => UserTransectionCubit()..getUserTransectionData()),
            ],
                child: const TransactionHistory()
            )
        );


      case RouteName.staticContentView:
        final args = settings.arguments as Map<String, dynamic>;
        return PageTransition(
            type: PageTransitionType.rightToLeft,
            child: BlocProvider(
            create: (BuildContext context) => StaticContentCubit()..getStaticContentData(contentText: args['content']),
            child: StaticContentScreen(args : args)
        )
        );


      case RouteName.faqS:
        return PageTransition(
            type: PageTransitionType.rightToLeft, child: BlocProvider(
            create: (BuildContext context) => FAQCubit()..getFAQs(), child: const FaqScreen())
        );


      case RouteName.editProfile:
        return PageTransition(
            type: PageTransitionType.rightToLeft,
            child: MultiBlocProvider(providers: [
              BlocProvider(create: (BuildContext context) => EditProfileCubit()),
              BlocProvider(create: (BuildContext context) => EditUserProfileCubit()),
            ], child: const EditProfileScreen()));


      case RouteName.wallet:
        return PageTransition(type: PageTransitionType.rightToLeft,
            child: MultiBlocProvider(providers:[
              BlocProvider(create: (BuildContext context) => WalletRewardsCubit()),
              BlocProvider(create: (BuildContext context) => WalletBalanceCubit()),
              BlocProvider(create: (BuildContext context) => LoginCoinCubit()),
              BlocProvider(create: (BuildContext context) => CollectLoginCoinCubit()),
              BlocProvider(create: (BuildContext context) => CollectCoinCubit()),
              BlocProvider(create: (BuildContext context) => NearByRewardCubit()),
              BlocProvider(create: (BuildContext context) => CollectNearByCubit()),
              BlocProvider(create: (BuildContext context) => RefRewardCubit()),
              BlocProvider(create: (BuildContext context) => StoreCubit()),

              // BlocProvider(create: (BuildContext context) => StoreCubit())
            ],child:  const WalletScreen()));

      case RouteName.singleNearByReward:
        final args = settings.arguments as Map<String, dynamic>;
        return PageTransition(type: PageTransitionType.rightToLeft,
            child: MultiBlocProvider(providers: [
              BlocProvider(create: (BuildContext context) => NearByRewardCubit()),
              BlocProvider(create: (BuildContext context) => CollectNearByCubit()),
            ], child: SingleNearByReward(argument : args)));




      case RouteName.helpSupport:
        return PageTransition(type: PageTransitionType.rightToLeft,
            child: MultiBlocProvider(providers: [
              BlocProvider(create: (BuildContext context) => EditProfileCubit()),
              BlocProvider(create: (BuildContext context) => SupportImageCubit()),
            ],
            child: const HelpSupportScreen()));

      case RouteName.bottomBarTabs:return PageTransition(
          type: PageTransitionType.rightToLeft,
          child: MultiBlocProvider(providers: [
              BlocProvider(create: (_) => GetHealthDateCubit()..getHealthDate(showLoader: true)),
              // Re-enable preload so you can inspect API traffic on Home
              BlocProvider(create: (_) => UpcomingChallengesCubit()..getUpcomingChallengesData()),
              BlocProvider(create: (_) => TotalNotifyCountCubit()..totalNotifyCount()),
              BlocProvider(create: (_) => TargetGoalCubit()..targetedGoal()),
            BlocProvider(create: (BuildContext context) => NearByRewardCubit()),
            // BlocProvider(create: (BuildContext context) => TargetGoalCubit())
          ],
              child: const BottomBarTabs()));


      case RouteName.aboutCentzCoins:
        final args = settings.arguments as Map<String, dynamic>;
        return PageTransition(
            type: PageTransitionType.rightToLeft,
            child: BlocProvider(
                create: (BuildContext context) => StaticContentCubit()..getStaticContentData(contentText: args['content']),
                child: AboutCentzCoins(args : args)
            )
        );


      case RouteName.storeListing:
        // final args = settings.arguments as Map<String, dynamic>;
        return PageTransition(
            type: PageTransitionType.rightToLeft,
        child: MultiBlocProvider(providers:  [
          BlocProvider(create: (BuildContext context) => StoreCubit()),
          BlocProvider(create: (BuildContext context) => BuyStoreOffersCubit()),
          BlocProvider(create: (BuildContext context) => WalletBalanceCubit())
        ],
        child: const StoreListing()));

      case RouteName.giftCardScreen:
        final args = settings.arguments as bool;
        return PageTransition(
            type: PageTransitionType.rightToLeft,
          child: BlocProvider(
              create: (BuildContext context) => GiftCardCubit(),
              child: GiftCardScreen(fromNavigation: args,),
          )
        );

      case RouteName.rewardsMap:
        return PageTransition(
            type: PageTransitionType.rightToLeft,
            child: MultiBlocProvider(
              providers: [
                BlocProvider(create: (BuildContext context) => NearByRewardCubit()),
                BlocProvider(create: (BuildContext context) => CollectNearByCubit()),
              ],
              child: const RewardsMapScreen(),
            ));



      case RouteName.storeDetails:
        final args = settings.arguments as Map;
        final data = args['data'] as Items;
        final offerTag = args['offerTag'] as bool? ?? false;
        return PageTransition(
          type: PageTransitionType.rightToLeft,
          child: MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => BuyStoreOffersCubit()),
              BlocProvider(create: (_) => WalletBalanceCubit())
            ],
            child: StoreDetails(args: data, offerTag: offerTag),
          ),
        );

      // case RouteName.storeDetails:
      //   final args = settings.arguments as Items;
      //   bool offerTag = false;
      //   return PageTransition(type: PageTransitionType.rightToLeft, child: StoreDetails(args: args));



      case RouteName.commonWebView:
        final args = settings.arguments as Map<String, dynamic>;
        return PageTransition(
            type: PageTransitionType.rightToLeft, child: BlocProvider(
          create: (context) => RedeemStatusCubit(),
          child: CommonWebViewScreen(args: args),
        )
        );

      case RouteName.voucher:
        final args = settings.arguments as Map<String, dynamic>;
        return PageTransition(
            type: PageTransitionType.rightToLeft,
            child: MultiBlocProvider(
              providers: [
                BlocProvider(create: (BuildContext context) => RedeemStatusCubit()),
                BlocProvider(create: (BuildContext context) => RewardsCubit()),
              ],
              child: VoucherScreen(args:args),
            )
        );

      case RouteName.locationVoucher:
        final args = settings.arguments as Map<String, dynamic>;
        return PageTransition(
            type: PageTransitionType.rightToLeft,
            child: MultiBlocProvider(providers: [
              BlocProvider(create: (BuildContext context) => NearByRewardCubit()),
              BlocProvider(create: (BuildContext context) => CollectNearByCubit()),
              BlocProvider(create: (BuildContext context) => RedeemStatusCubit()),
            ], child: LocationVoucherScreen(args : args)));

   // case RouteName.alarmHomeScreen:
   //      return PageTransition(
   //          type: PageTransitionType.rightToLeft,
   //          child: AlarmHomeScreen());

   // case RouteName.alarmEditScreen:
   //      return PageTransition(
   //          type: PageTransitionType.rightToLeft,
   //          child: const AlarmEditScreen());


      default:
        return PageTransition(type: PageTransitionType.bottomToTop, child: const NoRouteFound());
    }
  }
}

