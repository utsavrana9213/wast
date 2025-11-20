// import 'dart:io';
//
// import 'package:health/health.dart';
// import 'package:permission_handler/permission_handler.dart';
// import '../../main_common.dart';
// import '../../models/health_data_model/health_data.dart';

// class HealthService {
//
//   Future<bool> configureAndCheckAvailability() async {
//     health.configure();
//     if (Platform.isAndroid) {
//       final status = await health.getHealthConnectSdkStatus();
//       return status == HealthConnectSdkStatus.sdkAvailable;
//     }
//     return true;
//   }
//
//   Future<void> installHealthConnect() async {
//     await health.installHealthConnect();
//   }
//
//   Future<bool> requestPermissions() async {
//     if (Platform.isAndroid) {
//       Map<Permission, PermissionStatus> statuses = await [
//         Permission.activityRecognition,
//         Permission.locationWhenInUse,
//       ].request();
//
//       if (statuses[Permission.activityRecognition]!.isDenied) {
//         return false;
//       }
//     }
//
//     List<HealthDataType> types = [
//       HealthDataType.STEPS,
//       HealthDataType.SLEEP_SESSION,
//       HealthDataType.DISTANCE_DELTA,
//     ];
//
//     return await health.requestAuthorization(
//       types,
//       permissions: [HealthDataAccess.READ],
//     );
//   }
//
//   Future<List<HealthDataModel>> fetchCurrentMonthData() async {
//     DateTime now = DateTime.now();
//     DateTime startDate = DateTime(now.year, now.month, 1);
//     DateTime endDate = DateTime(now.year, now.month + 1, 0);
//     List<HealthDataModel> healthData = [];
//
//     try {
//       // Fetch steps for the whole month
//       int? totalSteps = await health.getTotalStepsInInterval(startDate, endDate);
//
//       // Fetch sleep data for the whole month
//       List<HealthDataPoint>? sleepData = await health.getHealthDataFromTypes(
//         startTime: startDate,
//         endTime: endDate,
//         types: [HealthDataType.SLEEP_SESSION],
//       );
//
//       // Fetch distance data for the whole month
//       List<HealthDataPoint>? distanceData = await health.getHealthDataFromTypes(
//         startTime: startDate,
//         endTime: endDate,
//         types: [HealthDataType.DISTANCE_DELTA],
//       );
//
//       // Process data into daily buckets
//       Map<DateTime, HealthDataModel> dailyData = {};
//       DateTime currentDate = startDate;
//       while (currentDate.isBefore(endDate) || currentDate.isAtSameMomentAs(endDate)) {
//         dailyData[currentDate] = HealthDataModel(date: currentDate);
//         currentDate = currentDate.add(const Duration(days: 1));
//       }
//
//       // Aggregate steps (since totalSteps is for the whole range, you may need daily breakdown via HealthDataPoint)
//       // For simplicity, we'll assume totalSteps can't be broken down daily this way; adjust if API supports it
//       if (totalSteps != null) {
//         // Evenly distribute or fetch daily steps if API allows
//       }
//
//       // Process sleep data
//       if (sleepData != null && sleepData.isNotEmpty) {
//         for (var data in sleepData) {
//           DateTime date = data.dateFrom;
//           DateTime dayKey = DateTime(date.year, date.month, date.day);
//           if (dailyData.containsKey(dayKey)) {
//             dailyData[dayKey] = HealthDataModel(
//               date: dayKey,
//               steps: dailyData[dayKey]!.steps,
//               sleepHours: dailyData[dayKey]!.sleepHours + (data.value as NumericHealthValue).numericValue / 3600,
//               distanceKm: dailyData[dayKey]!.distanceKm,
//             );
//           }
//         }
//       }
//
//       // Process distance data
//       if (distanceData != null && distanceData.isNotEmpty) {
//         for (var data in distanceData) {
//           DateTime date = data.dateFrom;
//           DateTime dayKey = DateTime(date.year, date.month, date.day);
//           if (dailyData.containsKey(dayKey)) {
//             dailyData[dayKey] = HealthDataModel(
//               date: dayKey,
//               steps: dailyData[dayKey]!.steps,
//               sleepHours: dailyData[dayKey]!.sleepHours,
//               distanceKm: dailyData[dayKey]!.distanceKm + (data.value as NumericHealthValue).numericValue / 1000,
//             );
//           }
//         }
//       }
//
//       healthData = dailyData.values.toList();
//     } catch (e) {
//       print("Error fetching batched data: $e");
//       rethrow;
//     }
//
//     return healthData;
//   }
// }





// class HealthDataService{
//
//   Future<void> _checkPlatformAndInitialize() async {
//     if (Platform.isAndroid) {
//       await _checkHealthConnectAvailability();
//     }
//     await _requestPermissionsAndFetchData();
//   }
//
//   Future<void> _checkHealthConnectAvailability() async {
//     try {
//       final status = await health.getHealthConnectSdkStatus();
//       setState(() {
//         _isHealthConnectAvailable = status == HealthConnectSdkStatus.sdkAvailable;
//       });
//       if (!_isHealthConnectAvailable) {
//         await _promptInstallHealthConnect();
//       }
//     } catch (e) {
//       print("Error checking Health Connect status: $e");
//     }
//   }
//
//   Future<void> _promptInstallHealthConnect() async {
//     bool? install = await showDialog<bool>(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text("Install Health Connect"),
//         content: const Text(
//             "Google Health Connect is required for health data. Would you like to install it?"),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context, false),
//             child: const Text("No"),
//           ),
//           TextButton(
//             onPressed: () => Navigator.pop(context, true),
//             child: const Text("Yes"),
//           ),
//         ],
//       ),
//     );
//
//     if (install == true) {
//       await health.installHealthConnect();
//       await _checkHealthConnectAvailability();
//     }
//   }
//
//   Future<void> _requestPermissionsAndFetchData() async {
//     if (Platform.isAndroid) {
//       Map<Permission, PermissionStatus> statuses = await [
//         Permission.activityRecognition,
//         Permission.locationWhenInUse,
//       ].request();
//
//       if (statuses[Permission.activityRecognition]!.isDenied) {
//         print("Activity recognition permission denied");
//         return;
//       }
//     }
//
//     // Request steps, sleep, and distance data
//     List<HealthDataType> types = [
//       HealthDataType.STEPS,
//       HealthDataType.SLEEP_SESSION,
//       HealthDataType.DISTANCE_DELTA, // Add distance data type
//     ];
//
//     bool authorized = await health.requestAuthorization(
//       types,
//       permissions: [HealthDataAccess.READ],
//     );
//
//     if (!authorized) {
//       print("Health data authorization denied");
//       return;
//     }
//
//     await _fetchCurrentMonthData();
//   }
//
//   Future<void> _fetchCurrentMonthData() async {
//     setState(() => _isLoading = true);
//
//     DateTime now = DateTime.now();
//     DateTime startDate = DateTime(now.year, now.month, 1);
//     DateTime endDate = DateTime(now.year, now.month + 1, 0);
//     List<Map<String, dynamic>> tempSteps = [];
//     List<Map<String, dynamic>> tempSleep = [];
//     List<Map<String, dynamic>> tempDistance = [];
//
//     try {
//       DateTime currentDate = startDate;
//       while (currentDate.isBefore(endDate) || currentDate.isAtSameMomentAs(endDate)) {
//         DateTime dayStart = DateTime(currentDate.year, currentDate.month, currentDate.day);
//         DateTime dayEnd = dayStart.add(const Duration(days: 1));
//
//         // Fetch steps
//         int? steps = await health.getTotalStepsInInterval(dayStart, dayEnd);
//
//         // Fetch sleep data
//         List<HealthDataPoint>? sleepData = await health.getHealthDataFromTypes(
//           startTime: dayStart,
//           endTime: dayEnd,
//           types: [HealthDataType.SLEEP_SESSION],
//         );
//
//
//
//         double totalSleepHours = 0;
//         if (sleepData != null && sleepData.isNotEmpty) {
//           for (var data in sleepData) {
//             if (data.value is NumericHealthValue) {
//               totalSleepHours += (data.value as NumericHealthValue).numericValue / 3600; // Seconds to hours
//             }
//           }
//         }
//
//         // Fetch distance data
//         List<HealthDataPoint>? distanceData = await health.getHealthDataFromTypes(
//           startTime: dayStart,
//           endTime: dayEnd,
//           types: [HealthDataType.DISTANCE_DELTA],
//         );
//         double totalDistanceKm = 0;
//         if (distanceData != null && distanceData.isNotEmpty) {
//           for (var data in distanceData) {
//             if (data.value is NumericHealthValue) {
//               totalDistanceKm += (data.value as NumericHealthValue).numericValue / 1000; // Meters to kilometers
//             }
//           }
//         }
//
//         tempSteps.add({
//           'date': dayStart,
//           'steps': steps ?? 0,
//         });
//
//         tempSleep.add({
//           'date': dayStart,
//           'sleepHours': totalSleepHours,
//         });
//
//         tempDistance.add({
//           'date': dayStart,
//           'distanceKm': totalDistanceKm,
//         });
//
//         currentDate = currentDate.add(const Duration(days: 1));
//       }
//
//       setState(() {
//         dailySteps = tempSteps;
//         dailySleep = tempSleep;
//         dailyDistance = tempDistance;
//         _isLoading = false;
//
//         debugPrint("Steps Data:=======> $tempSteps");
//         debugPrint("Sleep Data:=======> $tempSleep");
//         debugPrint("Distance Data:=====> $tempDistance");
//       });
//
//       // Pass all data to your cubit
//       // await context.read<PostSyncDataCubit>().postSyncData(context, {
//       //   'steps': tempSteps,
//       //   'sleep': tempSleep,
//       //   'distance': tempDistance,
//       // });
//
//     } catch (e) {
//       print("❌ Error fetching data: $e");
//       setState(() => _isLoading = false);
//     }
//   }
//
//
// }