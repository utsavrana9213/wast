import '../flavor_config/flavor_config.dart';
import '../helpers/env_helper.dart';

class ApiConstant {
  ApiConstant._();
  static final ApiConstant apiConstant = ApiConstant._();

  factory ApiConstant (){
    return apiConstant;
  }


  static String deepLinkBaseUri = 'https://api.centavizer.com';
  // static String deepLinkBaseUri = 'https://centavizer-backend.xicomtechnologies.com';
  // static String imagePath = 'https://centavizer-backend.xicomtechnologies.com/';
  static String apiBaseUrl = '${EnvHelper.baseUrl}/api';
  static  String imageUrlBaseUrl = '${AppEnvironment.baseUrl}/files/';

  /// API Urls
  static String signUp = '$apiBaseUrl/auth/registration';
  static String verifyOTP = '$apiBaseUrl/auth/verifyOtp';
  static String resendOTP = '$apiBaseUrl/auth/resendOtp';
  static String logIn = '$apiBaseUrl/auth/login';
  static String forgotPassword = '$apiBaseUrl/auth/forgotPassword';
  static String resetPassword = '$apiBaseUrl/auth/resetPassword';

  static String editProfile = '$apiBaseUrl/settings/editProfile';

  static String socialLogIn = '$apiBaseUrl/auth/socialLogin';

  static String logOut = '$apiBaseUrl/auth/logout';
  static String faqs = '$apiBaseUrl/settings/getFaq';
  static String changePassword = '$apiBaseUrl/settings/changePassword';
  static String createSupport = '$apiBaseUrl/settings/createSupport';
  static String deleteAccount = '$apiBaseUrl/auth/deleteAccount';
  static String staticContent = '$apiBaseUrl/settings/getStaticContent';
  static String getChallenge = '$apiBaseUrl/challenges';
  static String getJoinedChallenge = '$apiBaseUrl/challenges/getJoinedChallenges';
  static String getUpcomingChallenge = '$apiBaseUrl/challenges/getUpcomingChallenges';
  static String joinNewChallenge = '$apiBaseUrl/challenges/joinChallenge';

  // static String postSync = '$apiBaseUrl/';
  static String postSync = '$apiBaseUrl/health/healthSync';
  static String getHealthSync = '$apiBaseUrl/health/getHealthDataForSpecificUser';

  static String balance = '$apiBaseUrl/transactionsAndWallet/wallet';
  static String transactions = '$apiBaseUrl/transactionsAndWallet/transactions';
  static String useTransactions = '$apiBaseUrl/userStore/getUserShoppingHistory';

  static String graph = '$apiBaseUrl/health/getGraphData';
  static String barCharts = '$apiBaseUrl/health/getGraphData';

  static String rewards = '$apiBaseUrl/rewards';
  static String walletReward = '$apiBaseUrl/challenges/getChallengesBasedOnRewardType';
  static String collectCoin = '$apiBaseUrl/transactionsAndWallet/collectCoins';
  static String refReward = '$apiBaseUrl/rewards/get-reffer-reward';

  static String redeemStatus = '$apiBaseUrl/giftBit/updateGiftStatus';

  static String showLoginCoin = '$apiBaseUrl/dailyRewards/get-daily-reawrds';
  static String collectLoginCoin = '$apiBaseUrl/dailyRewards/collect-coins/';

  static String updateNotification = '$apiBaseUrl/notification/update-notification';
  static String getNotification = '$apiBaseUrl/notification/get-notification';

  static String getNotificationLog = '$apiBaseUrl/notification/get-user-notifications';
  static String getNotificationCount = '$apiBaseUrl/notification/get-notification-count';

  static String goal = '$apiBaseUrl/targetData/getTargetData';

  static String giftCards = '$apiBaseUrl/userStore/giftcards';
  static String redeemGiftCard = '$apiBaseUrl/userStore/redeemGiftCard?giftCardId=';
  static String getVoucherCode = '$apiBaseUrl/userStore/scrapeVoucherCode';
  static String homeBanners = '$apiBaseUrl/admin/static/banners?placement=homepage';

  // Leaderboard
  static String leaderboard = '$apiBaseUrl/leaderboard';



  //temp api
  // static String postSync = '$apiBaseUrl/health/healthSyncdData';
  static String getSync = '$apiBaseUrl/health/gethealthSyncdDataForSpecificUser';


  //-----near_by_flow_api_endpoints---------
  static String nearByApi = '$apiBaseUrl/nearbyRewards';
  static String collectNearByRewardApi = '$apiBaseUrl/nearbyRewards/claimReward';
  static String getAllNearByRewardApi = '$apiBaseUrl/nearbyRewards/getAllRewards';

  //---- store flow------
  static String storeListingApi = '$apiBaseUrl/userStore/getStore';
  static String buyStoreOffer = '$apiBaseUrl/userStore/buyItem';








}