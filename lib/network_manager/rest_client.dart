import 'dart:convert';
import 'dart:io';
import 'package:centavizers/helpers/storage_helper.dart';
import 'package:centavizers/models/auth_model/registration_model.dart';
import 'package:centavizers/models/challenges/get_challenges_model.dart';
import 'package:centavizers/models/distributed_reward_model.dart';
import 'package:centavizers/models/gift_card/gift_card_model.dart';
import 'package:centavizers/models/gift_card/voucher_code_model.dart';
import 'package:centavizers/models/home_model/graph_model.dart';
import 'package:centavizers/models/home_model/home_banners.dart';
import 'package:centavizers/models/log_notification_model/notification_count_model.dart';
import 'package:centavizers/models/log_notification_model/notification_log.dart';
import 'package:centavizers/models/reward_model.dart';
import 'package:centavizers/models/sync_model/post_sync_data_model.dart';
import 'package:centavizers/models/wallet_model/collect_coins_model.dart';
import 'package:centavizers/models/wallet_model/collect_login_coin.dart';
import 'package:centavizers/models/wallet_model/get_balance_model.dart';
import 'package:centavizers/models/wallet_model/near_by_reward.dart';
import 'package:centavizers/models/wallet_model/nearby_coin_claim_model.dart';
import 'package:centavizers/models/wallet_model/ref_reward_model.dart';
import 'package:centavizers/models/wallet_model/transection_model.dart';
import '../models/auth_model/forgot_password_model.dart';
import '../models/auth_model/resend_otp_model.dart';
import '../models/auth_model/reset_password_model.dart';
import '../models/auth_model/sign_in_model.dart';
import '../models/auth_model/social_login_model.dart';
import '../models/auth_model/verify_otp_model.dart';
import '../models/challenges/challenge_details.dart';
import '../models/challenges/joined_challenege_model.dart';
import '../models/gift_card/redeem_gift_card.dart';
import '../models/home_model/bar_chart_model.dart';
import '../models/home_model/upcoming_challenge_model.dart';
import '../models/home_model/user_goal_model.dart';
import '../models/redeem_status_model.dart';
import '../models/setting_model/create_support_model.dart';
import '../models/setting_model/delete_account_model.dart';
import '../models/setting_model/edit_profile_model.dart';
import '../models/setting_model/faq_model.dart';
import '../models/setting_model/log_out_model.dart';
import '../models/setting_model/static_content_model.dart';
import '../models/sync_model/get_health_filtered_model.dart';
import '../models/wallet_model/base_on_reward_model.dart';
import '../models/wallet_model/buy_store_offer_model.dart';
import '../models/wallet_model/reward_coin_model.dart';
import '../models/wallet_model/store_listing_model.dart';
import '../models/wallet_model/user_trasection_history.dart';
import '../models/leaderboard/leaderboard_model.dart';
import 'api_constant.dart';
import 'http_helper.dart';

class RestClient {
  static final RestClient getInstance = RestClient._internal();
  RestClient._internal();

  factory RestClient() {
    return getInstance;
  }

  static final HttpHelper _httpHelper = HttpHelper();



  static Future<RegistrationModel> userSignUp(String reqBody) async {
    var result = await _httpHelper.post(url: ApiConstant.signUp, body: reqBody);
    return RegistrationModel.fromJson(result);
  }

  static Future<VerifyOTPModel> verifyOtp(String reqBody) async {
    var result = await _httpHelper.post(url: ApiConstant.verifyOTP, body: reqBody);
    return VerifyOTPModel.fromJson(result);
  }


  static Future<ResendOTPModel> resendOtp(String reqBody) async {
    var result = await _httpHelper.post(url: ApiConstant.resendOTP, body: reqBody);
    return ResendOTPModel.fromJson(result);
  }

  static Future<SignInModel> userLogIn(String reqBody) async {
    var result = await _httpHelper.post(url: ApiConstant.logIn, body: reqBody);
    return SignInModel.fromJson(result);
  }

  static Future<ForgotPasswordModel> forgotPassword(String reqBody) async {
    var result = await _httpHelper.post(url: ApiConstant.forgotPassword, body: reqBody);
    return ForgotPasswordModel.fromJson(result);
  }

static Future<ResetPasswordModel> resetPassword(String reqBody) async {
  var result = await _httpHelper.put(url: ApiConstant.resetPassword, body: reqBody,isRequireAuthorization: true);
  return ResetPasswordModel.fromJson(result);
}

static Future<ResetPasswordModel> changePassword(String reqBody) async {
  var result = await _httpHelper.post(url: ApiConstant.changePassword, body: reqBody,isRequireAuthorization: true);
  return ResetPasswordModel.fromJson(result);
}

static Future<LogOutModel> logOutApi(String reqBody) async {
  var result = await _httpHelper.patch(url: ApiConstant.logOut, body: reqBody,isRequireAuthorization: true);
  return LogOutModel.fromJson(result);
}

static Future<FAQModel> faqApi() async {
  var result = await _httpHelper.get(url: ApiConstant.faqs,isRequireAuthorization: true);
  return FAQModel.fromJson(result);
}


  static Future<DeleteAccountModel> deleteAccount() async {
    var result = await _httpHelper.delete(url: ApiConstant.deleteAccount, isRequireAuthorization: true);
    return DeleteAccountModel.fromJson(result);
  }


  static Future<SocialLoginModel> socialLogIn(String body) async {
    var result = await _httpHelper.post(url: ApiConstant.socialLogIn,body: body);
    return SocialLoginModel.fromJson(result);
  }


  static Future<PostSyncModel> postSyncApi(String body) async {
    var result = await _httpHelper.post(url: ApiConstant.postSync,body: body,isRequireAuthorization: true);
    return PostSyncModel.fromJson(result);
  }


  static Future<PostSyncDataModel> getSyncApi({String? sourceName}) async {
    var result = await _httpHelper.get(url: "${ApiConstant.getSync}?source=$sourceName",isRequireAuthorization: true);
    return PostSyncDataModel.fromJson(result);
  }



  static Future<HealthFilterModel> getHealthSyncApi({String? sourceName, String? date}) async {
    var result = await _httpHelper.get(url: "${ApiConstant.getHealthSync}?source=$sourceName&date=$date",isRequireAuthorization: true);
    return HealthFilterModel.fromJson(result);
  }



  static Future<EditProfileModel> editProfileApi({File? file, Map<String, String>? pragma}) async {
     var result = await _httpHelper.uploadProfileForm(
        file: file,
        url: ApiConstant.editProfile,
        isRequireAuthorization: true,
        params: pragma,
      );
      return EditProfileModel.fromJson(result);
    }


  static Future<CreateSupportModel> submitHelpSupportApi({
    File? file, Map<String, String>? pragma, imgKeyName}) async {

    var result = await _httpHelper.createSupportForm(
      file: file,
      imageKeyName: imgKeyName,
      url: ApiConstant.createSupport,
      isRequireAuthorization: true,
      params: pragma,
    );
    return CreateSupportModel.fromJson(result);
  }




  static Future<StaticContentModel> staticContentApi({String? contentText}) async {
    var result = await _httpHelper.get(url: "${ApiConstant.staticContent}?type=$contentText", isRequireAuthorization: true);
    return StaticContentModel.fromJson(result);
  }


static Future<GetChallengeModel> getChallenge() async {
    var result = await _httpHelper.get(url: ApiConstant.getChallenge,isRequireAuthorization: true);
    return GetChallengeModel.fromJson(result);
  }

static Future<JoinChallengeModel> getJoinChallenge() async {
    var result = await _httpHelper.get(url: ApiConstant.getJoinedChallenge,isRequireAuthorization: true);
    return JoinChallengeModel.fromJson(result);
  }


static Future<GetChallengeDetailsModel> getChallengeDetails({String? sId}) async {
    var result = await _httpHelper.get(url: "${ApiConstant.getChallenge}/$sId",isRequireAuthorization: true);
    return GetChallengeDetailsModel.fromJson(result);
  }



static Future<dynamic> joinNewChallenge({String? sId}) async {
    var result = await _httpHelper.post(url: "${ApiConstant.joinNewChallenge}/$sId",isRequireAuthorization: true);
    return result;
  // return JoinNewChallengeModel.fromJson(result);

}


  static Future<UpcomingChallengeModel> getUpcomingChallenge() async {
    var result = await _httpHelper.get(url: ApiConstant.getUpcomingChallenge,isRequireAuthorization: true);
    return UpcomingChallengeModel.fromJson(result);
  }

  static Future<WalletBalanceModel> walletBalance() async {
    var result = await _httpHelper.get(url: ApiConstant.balance,isRequireAuthorization: true);
    return WalletBalanceModel.fromJson(result);
  }


  static Future<TransactionsModel> transection({int page = 1, int limit = 20}) async {
    var result = await _httpHelper.get(
      url: "${ApiConstant.transactions}?page=$page&limit=$limit",
      isRequireAuthorization: true
    );
    return TransactionsModel.fromJson(result);
  }




  static Future<GraphModel> getGraphApi({required params}) async {
    var result = await _httpHelper.get(url: "${ApiConstant.graph}?type=$params", isRequireAuthorization: true);
    return GraphModel.fromJson(result);
  }


  static Future<BarCharModel> getBarChartsApi({String? startDate, String? endDate}) async {
    var result = await _httpHelper.get(url: "${ApiConstant.barCharts}?startDate=$startDate&endDate=$endDate", isRequireAuthorization: true);
    return BarCharModel.fromJson(result);
  }



  static Future<RewardModel> getReward({String? type}) async {
    var result = await _httpHelper.get(url: "${ApiConstant.rewards}?type=$type", isRequireAuthorization: true);
    return RewardModel.fromJson(result);
  }



  static Future<BasedOnRewardTypeModel> getWalletReward({String? sourceName, String? date}) async {
    var result = await _httpHelper.get(url: ApiConstant.walletReward,isRequireAuthorization: true);
    return BasedOnRewardTypeModel.fromJson(result);
  }



  static Future<CollectCoinsModel> collectCoinsApi({String? sId}) async {
    var result = await _httpHelper.get(url: "${ApiConstant.collectCoin}/$sId",isRequireAuthorization: true);
    return CollectCoinsModel.fromJson(result);
  }



  static Future<RewardCoinsModel> showLoginCoinsApi() async {
    var result = await _httpHelper.get(url: ApiConstant.showLoginCoin,isRequireAuthorization: true);
    return RewardCoinsModel.fromJson(result);
  }



  static Future<CollectLoginCoinsModel> collectLoginCoinsApi({String? rewardId}) async {
    var result = await _httpHelper.post(url: "${ApiConstant.collectLoginCoin}?rewardId=$rewardId",isRequireAuthorization: true);
    return CollectLoginCoinsModel.fromJson(result);
  }



  static Future<RedeemStatusModel> checkRedeemStatus({required String reqBody}) async {
    var result = await _httpHelper.put(url: ApiConstant.redeemStatus, body: reqBody,isRequireAuthorization: true);
    return RedeemStatusModel.fromJson(result);
    // return result;
  }


  //--near_by_reward_api

  static Future<NearByReward> getNearReward() async {
    final lat = StorageHelper().getLat();
    final long = StorageHelper().getLong();
    final url = "${ApiConstant.nearByApi}?long=$long&lat=$lat&distance=20000";
    
    var result = await _httpHelper.get(url: url, isRequireAuthorization: true);
    return NearByReward.fromJson(result);
  }

  static Future<WallerRewardClaimModel> collectNearBysApi({required String rewardId}) async {
    var result = await _httpHelper.get(url: "${ApiConstant.collectNearByRewardApi}?rewardId=$rewardId",isRequireAuthorization: true);
    return WallerRewardClaimModel.fromJson(result);
  }


  static Future<DistributedBadgeModel> getAllNearBysApi({required String page, limit, type}) async {
    var result = await _httpHelper.get(url: "${ApiConstant.getAllNearByRewardApi}?type=$type",
        // var result = await _httpHelper.get(url: "${ApiConstant.getAllNearByRewardApi}?page=$page&limit=$limit&type=$type",
        isRequireAuthorization: true);
    return DistributedBadgeModel.fromJson(result);
  }


  static Future<dynamic> manageNotification({bodyParams}) async {
    var result = await _httpHelper.post(url: ApiConstant.updateNotification, body: bodyParams, isRequireAuthorization: true);
    return result;
  }


  static Future<dynamic> getNotification() async {
    var result = await _httpHelper.get(url: '${ApiConstant.getNotification}?permissionStatus=${StorageHelper().getNotificationPermission()}', isRequireAuthorization: true);
    return result;
  }


  static Future<NotificationLogModel> getNotificationLog({page , limit}) async {
    var result = await _httpHelper.get(url: '${ApiConstant.getNotificationLog}?page=$page&limit=$limit',isRequireAuthorization: true);
    return NotificationLogModel.fromJson(result);
  }


  static Future<NotificationCountModel> getNotificationCount() async {
    var result = await _httpHelper.get(url: ApiConstant.getNotificationCount,isRequireAuthorization: true);
    return NotificationCountModel.fromJson(result);
  }


  static Future<RefRewardModel> getRefReward() async {
    var result = await _httpHelper.get(url: ApiConstant.refReward, isRequireAuthorization: true);
    return RefRewardModel.fromJson(result);
  }


  static Future<UserGoalModel> getTargetGoal() async {
    var result = await _httpHelper.get(url: ApiConstant.goal, isRequireAuthorization: true);
    return UserGoalModel.fromJson(result);
  }




  static Future<StoreListingModel> getStoreListingApi() async {
    var result = await _httpHelper.get(url: ApiConstant.storeListingApi, isRequireAuthorization: true);
    return StoreListingModel.fromJson(result);
  }

  // Leaderboard
  static Future<LeaderboardModel> getLeaderboard() async {
    final result = await _httpHelper.get(url: ApiConstant.leaderboard, isRequireAuthorization: true);
    return LeaderboardModel.fromJson(result);
  }

  static Future<BuyStoreOfferModel> buyStoreOffer(String ids, brand) async {
    var result = await _httpHelper.post(url: "${ApiConstant.buyStoreOffer}?itemId=$ids&brand=$brand", isRequireAuthorization: true);
    return BuyStoreOfferModel.fromJson(result);
  }



  static Future<UserTransectionModel> userTransection() async {
    var result = await _httpHelper.get(url: ApiConstant.useTransactions,isRequireAuthorization: true);
    // var result = await _httpHelper.get(url: '${ApiConstant.useTransactions}?page=${page ?? '1'}&limit=${limit??'10'}',isRequireAuthorization: true);
    return UserTransectionModel.fromJson(result);
  }

  static Future<GiftCardModel> fetchGiftCards() async{
    var result = await _httpHelper.get(url: ApiConstant.giftCards,isRequireAuthorization: true);
   return GiftCardModel.fromJson(result);
  }

  static Future<RedeemGiftCardModel> redeemGiftCard(String giftCardId, String brandCode) async{
    final result = await _httpHelper.post(url: "${ApiConstant.redeemGiftCard}$giftCardId&brandCode=$brandCode", isRequireAuthorization: true);
    return RedeemGiftCardModel.fromJson(result);
  }

  static Future<VoucherModel> getVoucherCode(Map<String, dynamic> data) async{
    final result = await _httpHelper.post(url: ApiConstant.getVoucherCode, body: jsonEncode(data));
    return VoucherModel.fromJson(result);
  }

  static Future<HomeBanners> getHomeBanners() async{
    final result = await _httpHelper.get(url: ApiConstant.homeBanners,isRequireAuthorization: true);
    return HomeBanners.fromJson(result);
  }




}