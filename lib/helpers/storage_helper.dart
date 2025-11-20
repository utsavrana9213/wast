import 'dart:convert';
import 'package:centavizers/models/home_model/upcoming_challenge_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../components/print_value.dart';
import '../main_common.dart';
import '../routes/routes_name.dart';

class StorageHelper {
  StorageHelper._();
  static final StorageHelper storageHelper = StorageHelper._();

  factory StorageHelper (){
    return storageHelper;
  }

  late SharedPreferences _pref;

  Future<void> init() async {
    _pref = await SharedPreferences.getInstance();
  }

  Future<void> clear({String? routeName}) async{
    try{
      if(StorageHelper().getUserLogInType() == 'google'){
        await GoogleSignIn().signOut();
      }else if (StorageHelper().getUserLogInType() == 'Apple'){
        await FirebaseAuth.instance.signOut();
      }
    }catch (e){
      printValue(tag: 'Error while signout && clear data:=====> ',e.toString());
    }
    _pref.clear();
    Navigator.pushNamedAndRemoveUntil(navigatorKey.currentContext!, routeName??RouteName.logIn, (route) => false);
    debugPrint("LOGOUT ISSUE: clearing local pref");
  }


  void setIsFirstLaunch({value}){_pref.setBool("isLoginYes", value ?? true);}
  bool getIsFirstLaunch(){return _pref.getBool('isLoginYes')??false;}

  void setIsRemember(){_pref.setBool("setIsRememberYes", false);}
  bool getIsRemember(){return _pref.getBool('setIsRememberYes')??false;}


  void setDeviceId(String id) {_pref.setString('device_id', id);}
  String getDeviceId()  {return _pref.getString('device_id')??"";}

  void setAppVersionId(String id) {_pref.setString('app_version_id', id);}
  String getAppVersionId()  {return _pref.getString('app_version_id')??"";}

  void setDeviceType(String type) {_pref.setString('device_Type', type);}
  String getDeviceType()  {return _pref.getString('device_Type')??"";}


  void setProfileImage(String type) {_pref.setString('profilePic', type);}
  String getProfileImage()  {return _pref.getString('profilePic')??"";}


  void setUserRef(String type) {_pref.setString('ref_code', type);}
  String getUserRef()  {return _pref.getString('ref_code')??"";}


  void setPref(bool type) {_pref.setBool('pref', type);}
  bool getPref()  {return _pref.getBool('pref')??false;}

  void setRefBy(String type) {_pref.setString('ref_by_code', type);}
  String getRefBy()  {return _pref.getString('ref_by_code')??"";}


  void setDefaultLocation(String defaultLocation){_pref.setString("user_default_location", defaultLocation);}
  String getDefaultLocation(){return _pref.getString('user_default_location')??'';}

  void setDefaultLocationId(String defaultLocationId){_pref.setString("user_default_location_id", defaultLocationId);}
  String getDefaultLocationId(){return _pref.getString('user_default_location_id')??'';}

  void setDefaultLocationZipCode(String zipcode){_pref.setString("user_default_location_zipcode", zipcode);}
  String getDefaultLocationZipCode(){return _pref.getString('user_default_location_zipcode')??'';}

  void setUserName(String userName) {_pref.setString('user_name', userName);}
  String getUserName() {return _pref.getString('user_name')??"";}

  void setUserBearerToken(String token) {_pref.setString('user_token', token);}
  String getUserBearerToken()  {return _pref.getString('user_token')??"";}

  void setGoogleToken(String token) {_pref.setString('google_token', token);}
  String getGoogleToken()  {return _pref.getString('google_token')??"";}

  void setUserId(String userId) {_pref.setString('user_id', userId);}
  String getUserId()  {return _pref.getString('user_id')??"";}

  void setUserEmail(String email) {_pref.setString('user_email', email);}
  String getUserEmail() {return _pref.getString('user_email')??"";}

  void setUserMobileNumber(String mobileNumber) {_pref.setString('user_mobile_number', mobileNumber);}
  String getUserMobileNumber() {return _pref.getString('user_mobile_number')??"";}

  void setUserCountryCode(String countryCode)  {_pref.setString('user_country_code', "($countryCode)");}
  String getUserCountryCode() {return _pref.getString('user_country_code')??"";}

  void setUserLogInType(String type) {_pref.setString('user_login_type', type);}
  String getUserLogInType() {return _pref.getString('user_login_type')??"";}

  void setVoucherLink(String link) {_pref.setString('voucher_link', link);}
  String getVoucherLink() {return _pref.getString('voucher_link')??"";}

  void setWalletBalance(String balance) {_pref.setString('wallet_balance', balance);}
  String getWalletBalance() {return _pref.getString('wallet_balance')??"";}

  void setLocation(String location) {_pref.setString('location', location);}
  String getLocation() {return _pref.getString('location')??"";}

  void setLat(String lat) {_pref.setString('lat', lat);}
  String getLat() {return _pref.getString('lat')??"0.0";}

  void setLong(String long) {_pref.setString('long', long);}
  String getLong() {return _pref.getString('long')??"0.0";}

  // Daily login auto-claim guard (store last claimed date as yyyy-MM-dd)
  void setDailyLoginAutoClaimDate(String date) {_pref.setString('daily_login_auto_claim_date', date);}  
  String getDailyLoginAutoClaimDate() {return _pref.getString('daily_login_auto_claim_date')??"";}

  void setLastHealthSyncDate(DateTime date) {_pref.setString('last_health_sync_date', date.toIso8601String());}
  DateTime? getLastHealthSyncDate() {
    final dateStr = _pref.getString('last_health_sync_date');
    return dateStr != null ? DateTime.parse(dateStr) : null;
  }




  void setNotificationPermission({value}) {_pref.setBool('permission', value);}
  bool getNotificationPermission() {return _pref.getBool('permission')??false;}






  void setAutoComplete(String autoCompleteText) {
    List<String> list = getAutoComplete();
    if(list.contains(autoCompleteText)){
      list.remove(autoCompleteText);
    }
    list.add(autoCompleteText);
    if(list.length == 21){
      list.removeAt(20);
    }
    _pref.setStringList('auto_complete', list.reversed.toList());
  }


  List<String> getAutoComplete() {return _pref.getStringList('auto_complete')??[];

  }



  // Language Pref
  Locale setLocale(String languageCode) {_pref.setString('user_language_code', languageCode);return _locale(languageCode);}
  Locale getLocale() {String languageCode = _pref.getString('user_language_code') ?? "en";return _locale(languageCode);}
  Locale _locale(String languageCode) {return languageCode.isNotEmpty ? Locale(languageCode, '') : const Locale('en', '');}



  //---testing upcoming cache-------

  static const String _cacheKey = 'upcomingChallenges';
  Future<void> cacheUpcomingChallenges(UpcomingChallengeModel model) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String encodedData = jsonEncode(model.toJson());
    await prefs.setString(_cacheKey, encodedData);
  }

  Future<UpcomingChallengeModel?> loadCachedUpcomingChallenges() async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? cachedData = prefs.getString(_cacheKey);
      if (cachedData != null) {
        try {
          final decodedData = jsonDecode(cachedData) as Map<String, dynamic>;
          return UpcomingChallengeModel.fromJson(decodedData);
        } catch (e) {
          print('Error decoding cached UpcomingChallengeModel: $e');
          return null;
        }
      }
      return null;
    }




}