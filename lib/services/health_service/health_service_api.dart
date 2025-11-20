import 'dart:convert';
import 'package:centavizers/components/print_value.dart';
import 'package:centavizers/helpers/string_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../helpers/storage_helper.dart';
import 'package:http/http.dart' as http;
import '../../network_manager/local_storage_cubit.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/toast_message.dart';

Future<bool> fetchFitnessDataWithStatus(BuildContext context) async {
  try {
    await fetchFitnessData(context);
    return true;
  } catch (e) {
    print("Error fetching fitness data: $e");
    return false;
  }
}


Future<Map<String, dynamic>> fetchFitnessData(BuildContext context) async {
  DateTime now = DateTime.now();

  // Set time range for the last 7 days (6 previous + today)
  DateTime start = DateTime(now.year, now.month, now.day - 6, 0, 0, 0, 0);
  DateTime end = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

  final response = await http.post(
    Uri.parse('https://www.googleapis.com/fitness/v1/users/me/dataset:aggregate'),
    headers: {
      'Authorization': 'Bearer ${StorageHelper().getGoogleToken()}',
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      "aggregateBy": [
        {"dataTypeName": "com.google.step_count.delta"},
        {"dataTypeName": "com.google.distance.delta"},
        {"dataTypeName": "com.google.calories.expended"}
      ],
      "startTimeMillis": start.millisecondsSinceEpoch,
      "endTimeMillis": end.millisecondsSinceEpoch,
    }),
  );


  if (response.statusCode == 200) {
    Map<String, dynamic> rawData = jsonDecode(response.body);
  // printValue(rawData,tag: "${rawData}");
    Map<String, dynamic> parseFitnessData(Map<String, dynamic> data, context) {
      // Maps to aggregate data by day
      Map<DateTime, List<Map<String, dynamic>>> dailySteps = {};
      Map<DateTime, List<Map<String, dynamic>>> dailyDistance = {};
      Map<DateTime, List<Map<String, dynamic>>> dailyKal = {};

      // Process raw data
      if (data['bucket'] != null && data['bucket'].isNotEmpty) {
        for (var bucket in data['bucket']) {

          if (bucket['dataset'] != null && bucket['dataset'].isNotEmpty) {
            for (var dataset in bucket['dataset']) {
              if (dataset['point'] != null && dataset['point'].isNotEmpty) {
                for (var point in dataset['point']) {
                  String originDataSourceId = point['originDataSourceId'] ?? '';
                  BigInt startNano = BigInt.parse(point['startTimeNanos']);
                  BigInt endNano = BigInt.parse(point['endTimeNanos']);
                  int startMillis = (startNano ~/ BigInt.from(1000000)).toInt();
                  int endMillis = (endNano ~/ BigInt.from(1000000)).toInt();

                  DateTime startDateTime = DateTime.fromMillisecondsSinceEpoch(startMillis);
                  DateTime endDateTime = DateTime.fromMillisecondsSinceEpoch(endMillis);
                  DateTime dayKey = DateTime(startDateTime.year, startDateTime.month, startDateTime.day);


                  String sourceClassification = classifySource(originDataSourceId);
                  bool isManual = sourceClassification == 'user_manual_entry';

                  bool isAutomatic = sourceClassification.contains('sensor')
                      || sourceClassification.contains('computed')
                      || sourceClassification == 'wear_os_device';

                  bool isWatch = sourceClassification == 'wear_os_device';
                  // || sourceClassification.contains('google_ios_fit')


                  Map<String, dynamic> dataPoint = {
                    'startDateTime': startDateTime.toIso8601String(),
                    'endDateTime': endDateTime.toIso8601String(),
                    'source': sourceClassification,
                    'isManual': isManual,
                    'isAutomatic': isAutomatic,
                  };



                  String dataType = dataset['dataSourceId'] ?? '';
                  // String dataTypeName = dataset['dataTypeName'] ?? '';

                  // print("dataTypeName======>${dataTypeName}");
                  // print("dataType======>${dataType}");
                  // print("originDataSourceId======>${originDataSourceId}");
                  // print("sourceClassification======>${sourceClassification}");
                  // print("isManual======>${isManual}");
                  // print("isAutomatic======>${isAutomatic}");
                  // print("originDataSourceId======>${originDataSourceId}");



                  if (dataType.contains('step_count')) {
                    String steps = point['value'] != null && point['value'].isNotEmpty
                        ? point['value'][0]['intVal'].toString()
                        : '0';
                    if (!isAutomatic || (StorageHelper().getPref() && !isWatch)) {
                      // print("Skipping step entry========> isAutomatic: $isAutomatic, isWatch: $isWatch, getPref: ${StorageHelper().getPref()}");
                      continue;
                    }
                    dataPoint['steps'] = steps;
                    if (!dailySteps.containsKey(dayKey)) {
                      dailySteps[dayKey] = [];
                    }
                    dailySteps[dayKey]!.add(dataPoint);
                  }


                  else if (dataType.contains('distance')) {
                    String distance = point['value'] != null && point['value'].isNotEmpty
                        ? point['value'][0]['fpVal'].toString()
                        : '0.0';
                    if (!isAutomatic || (StorageHelper().getPref() && !isWatch)) {
                      continue;
                    }
                    dataPoint['distanceMeters'] = distance;
                    if (!dailyDistance.containsKey(dayKey)) {
                      dailyDistance[dayKey] = [];
                    }
                    dailyDistance[dayKey]!.add(dataPoint);
                  }
                  else if (dataType.contains('calories')) {
                    String kal = point['value'] != null && point['value'].isNotEmpty
                        ? point['value'][0]['fpVal'].toString()
                        : '0.0';
                    if (!isAutomatic || (StorageHelper().getPref() && !isWatch)) {
                      continue;
                    }
                    dataPoint['caloriesKcal'] = kal;
                    if (!dailyKal.containsKey(dayKey)) {
                      dailyKal[dayKey] = [];
                    }
                    dailyKal[dayKey]!.add(dataPoint);
                  }

                }
              }
            }
          }
        }
      }

      // Generate 7-day structure with aggregated data
      List<Map<String, dynamic>> stepsResult = [];
      List<Map<String, dynamic>> distanceResult = [];
      List<Map<String, dynamic>> kalResult = [];

      for (int i = 0; i < 7; i++) {
        DateTime day = now.subtract(Duration(days: 6 - i));
        DateTime dayKey = DateTime(day.year, day.month, day.day);
        DateTime dayStart = DateTime(day.year, day.month, day.day, 0, 0, 0);
        DateTime dayEnd = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
        // Steps
        if (dailySteps.containsKey(dayKey) && dailySteps[dayKey]!.isNotEmpty) {
          int totalSteps = dailySteps[dayKey]!.fold(
            0, (sum, point) => sum + int.parse(point['steps']),
          );
          dailySteps[dayKey]!.sort((a, b) => DateTime.parse(a['startDateTime']).compareTo(DateTime.parse(b['startDateTime'])));
          String endTime = dailySteps[dayKey]!.last['endDateTime'];
          stepsResult.add({
            'date': endTime,
            'steps': totalSteps.toString(),
          });
        } else {
          stepsResult.add({
            'date': dayEnd.toIso8601String(),
            'steps': '0',
          });
        }


        if (dailyDistance.containsKey(dayKey) && dailyDistance[dayKey]!.isNotEmpty) {
          double totalDistance = dailyDistance[dayKey]!.fold(
              0.0, (sum, point) => sum + double.parse(point['distanceMeters'])) / 1000;
          dailyDistance[dayKey]!.sort((a, b) =>
              DateTime.parse(a['startDateTime']).compareTo(DateTime.parse(b['startDateTime'])));
          String endTime = dailyDistance[dayKey]!.last['endDateTime'];
          distanceResult.add({
            'date': endTime,
            'distanceKm': totalDistance.toString(),
          });
        } else {
          distanceResult.add({
            'date': dayEnd.toIso8601String(),
            'distanceKm': '0.0',
          });
        }

        // Calories
        if (dailyKal.containsKey(dayKey) && dailyKal[dayKey]!.isNotEmpty) {
          double totalKal = dailyKal[dayKey]!.fold(
              0.0, (sum, point) => sum + double.parse(point['caloriesKcal']));
          dailyKal[dayKey]!.sort((a, b) =>
              DateTime.parse(a['startDateTime']).compareTo(DateTime.parse(b['startDateTime'])));
          String endTime = dailyKal[dayKey]!.last['endDateTime'];
          kalResult.add({
            'date': endTime,
            'kal': totalKal.toStringAsFixed(2),
          });
        } else {
          kalResult.add({
            'date': dayEnd.toIso8601String(),
            'kal': '0.0',
          });
        }
      }


      // Prepare the params for API
      var params = {
        "data": {
          'steps': stepsResult,
          'calories': kalResult,
          'distance': distanceResult
        },
        "source": StorageHelper().getDeviceType() == "iOS" ? 'apple_healthkit' : "google_health_connect"
      };

      
      // Convert to JSON string
      String jsonParams = json.encode(params);

      RestClient.postSyncApi(jsonParams);

      return {
        'steps': stepsResult,
        'calories': kalResult,
        'distance': distanceResult
      };
    }

    Map<String, dynamic> parsedData = parseFitnessData(rawData, context);
    // printValue(parsedData, tag: "params=====>${parsedData}");

    return parsedData;
  }
  else {
    if (response.statusCode == 401) {
      context.read<StorageCubit>().clearStorage();
      StorageHelper().clear();
      toastMessage(AppString.sessionExpire);
    }
    throw Exception('Failed to fetch fitness data: ${response.body}');
  }
}


// Function to classify source type
String classifySource(String originDataSourceId) {
  // The 'true' acts as the value being switched on, allowing each case to have a 'when' clause.
  String classification = switch (true) {
  // Check for manual user input first, as it's the most specific
    _ when originDataSourceId.contains('user_input') => 'user_manual_entry',
  // Then check for device-specific classifications
    _ when originDataSourceId.contains('com.google.android.wearable.fitness') => 'wear_os_device',
    _ when originDataSourceId.contains('com.google.android.gms') => 'phone_internal_sensor_or_computed',
    _ when originDataSourceId.contains('com.google.android.apps.fitness') => 'google_fit_app',
  // General classifications for raw/derived data
    _ when originDataSourceId.contains('raw:') => 'raw_sensor_data',
    _ when originDataSourceId.contains('derived:') => 'derived_data',
  // Fallback for anything not matched
    _ => 'unknown',
  };
  return classification;
}

// Your existing logic for isManual and isAutomatic remains the same:
// String sourceClassification = classifySource(originDataSourceId);
// bool isManual = sourceClassification == 'user_manual_entry';
// bool isAutomatic = sourceClassification.contains('sensor')
//     || sourceClassification.contains('computed')
//     || sourceClassification == 'wear_os_device';
// String classifySource(String originDataSourceId) {
//   if (originDataSourceId.contains('com.google.android.wearable.fitness')) {
//     return 'wear_os_device';
//   } else if (originDataSourceId.contains('com.google.android.gms')) {
//     return 'phone_internal_sensor_or_computed'; }
//   //   else if (originDataSourceId.contains('com.google.ios.fit')) { // originDataSourceId.contains('com.google.ios.fit')
//   //   return 'google_ios_fit';
//   // }
//     else if (originDataSourceId.contains('com.google.android.apps.fitness')) {
//     return 'google_fit_app';
//   } else if (originDataSourceId.contains('user_input')) {
//     return 'user_manual_entry';
//   } else if (originDataSourceId.contains('raw:')) {
//     return 'raw_sensor_data';
//   } else if (originDataSourceId.contains('derived:')) {
//     return 'derived_data';
//   }
//   return 'unknown';
// }
// String classifySource(String dataSourceId) {
//   dataSourceId = dataSourceId.toLowerCase();
//
//   // Manual entries
//   if (dataSourceId.contains('user_input')) {
//     print("data0=======>${"user_input"}");
//     return 'manual';
//   }
//   // Phone sensors (Motorola, Xiaomi, etc.)
//   else if (dataSourceId.contains('raw:com.google') && dataSourceId.contains(':pedometer')) {
//     print("data1=======>${"phone_sensor"}");
//     return 'phone_sensor';
//   }
//
//   // Google's computed data
//   else if (dataSourceId.contains('derived:com.google.android.gms')) {
//     print("data2=======>${"computed_google"}");
//     return 'computed_google';
//   }
//
//   // Manufacturer-specific computations
//   else if (dataSourceId.contains('derived:com.google.android.fit')) {
//     print("data3=======>${"computed_manufacturer"}");
//     return 'computed_manufacturer';
//   }
//   else{
//     print("data4=======>${"other"}");
//     return 'other';
//   }
//
// }




