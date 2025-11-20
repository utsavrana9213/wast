// Function to request initial permissions
import 'dart:io';
import 'package:centavizers/utils/toast_message.dart';
import 'package:health/health.dart';
import 'package:permission_handler/permission_handler.dart';
import '../main_common.dart';

requestInitialPermissions() async {
  bool allDone = false;
  try {
    if (Platform.isAndroid) {
      // Check Health Connect availability first
      final healthConnectStatus = await health.getHealthConnectSdkStatus();
      bool isHealthConnectAvailable = healthConnectStatus == HealthConnectSdkStatus.sdkAvailable;
      if (!isHealthConnectAvailable) {
        toastMessage('Health Connect is not available on this device.');
        await health.installHealthConnect();
        if (healthConnectStatus == HealthConnectSdkStatus.sdkUnavailable) {
          toastMessage('Health Connect is not supported on this Android version.');
          // return; // Exit early or implement a fallback
        } else if (healthConnectStatus == HealthConnectSdkStatus.sdkUnavailableProviderUpdateRequired) {
          toastMessage('Health Connect is supported but not installed. Please install it from the Play Store.');
          await health.installHealthConnect();
          return;
        }
        // allDone = false;
      }
      else{
        allDone = true;
      }

      // General Android permissions
      Map<Permission, PermissionStatus> statuses = await [
        Permission.activityRecognition,
        Permission.sensors,
        Permission.locationWhenInUse,
      ].request();

      if (statuses[Permission.activityRecognition]!.isDenied) {
        // print("Android: Activity recognition permission denied");
        if (statuses[Permission.activityRecognition]!.isPermanentlyDenied) {
          await openAppSettings();
        }
      }
      if (statuses[Permission.locationWhenInUse]!.isDenied) {
        // print("Android: Location permission denied");
        if (statuses[Permission.locationWhenInUse]!.isPermanentlyDenied) {
          await openAppSettings();
        }
      }

      // Health Connect permissions with matching types and permissions
      List<HealthDataType> types = [
        HealthDataType.STEPS,
        HealthDataType.DISTANCE_DELTA,
        HealthDataType.ACTIVE_ENERGY_BURNED,
      ];
      List<HealthDataAccess> permissions = [HealthDataAccess.READ,HealthDataAccess.READ,HealthDataAccess.READ];

      bool healthAuthorized = await health.requestAuthorization(
        types,
        permissions: permissions,
      );
      if (!healthAuthorized) {
        // print("Android: Health Connect authorization denied");
      }

    }
    else if (Platform.isIOS) {
      // General iOS permissions
      Map<Permission, PermissionStatus> statuses = await [Permission.locationWhenInUse].request();

      if (statuses[Permission.locationWhenInUse]!.isDenied) {
        // print("iOS: Location permission denied");
        if (statuses[Permission.locationWhenInUse]!.isPermanentlyDenied) {
          await openAppSettings();
        }
      }

      // HealthKit permissions with matching types and permissions
      List<HealthDataType> types = [
        HealthDataType.STEPS,
        // HealthDataType.SLEEP_ASLEEP,
        HealthDataType.DISTANCE_WALKING_RUNNING,
        // HealthDataType.HEART_RATE,
        HealthDataType.ACTIVE_ENERGY_BURNED,
      ];
      List<HealthDataAccess> permissions = [
        HealthDataAccess.READ,
        HealthDataAccess.READ,
        HealthDataAccess.READ
      ];

      bool healthAuthorized = await health.requestAuthorization(
        types,
        permissions: permissions,
      );
      if (!healthAuthorized) {
        // print("iOS: HealthKit authorization denied");
      }
    }
  } catch (e) {
    // print("Error requesting permissions: $e");
  }

  return allDone;

}