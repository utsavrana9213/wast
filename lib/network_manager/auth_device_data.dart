import 'dart:io';
import 'package:centavizers/components/print_value.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../helpers/storage_helper.dart';

class UserAuthenticationApis{

  ///****************** Get Device Unique ID ******************///


  // Future<String> getPermanentId() async {
  //   String? deviceId = await FlutterKeychain.get(key: 'device_id');
  //   if (deviceId == null) {
  //     deviceId = const Uuid().v4(); // Generate a UUID
  //     await FlutterKeychain.put(key: 'device_id', value: deviceId);
  //   }
  //   return deviceId;
  // }

  Future<String> getId() async {
    DeviceInfoPlugin? deviceInfo = DeviceInfoPlugin();
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String version = packageInfo.version;
    String buildNumber = packageInfo.buildNumber;
    StorageHelper().setAppVersionId('$version ($buildNumber)');
    if (Platform.isIOS) {
      var iosDeviceInfo = await deviceInfo.iosInfo;
      printValue("Device Id:- ${iosDeviceInfo.identifierForVendor}");
      // String udid = await FlutterUdid.udid;
      // print("udid==========>${udid}");
      StorageHelper().setDeviceId(iosDeviceInfo.identifierForVendor!);
      StorageHelper().setDeviceType('iOS');
      return iosDeviceInfo.identifierForVendor!;
    } else {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      StorageHelper().setDeviceId(androidDeviceInfo.id);
      StorageHelper().setDeviceType('Android');

      printValue("Device Id:- ${androidDeviceInfo.id}");


      return androidDeviceInfo.id;
    }
  }
}
