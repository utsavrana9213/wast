import 'dart:convert';
import 'package:centavizers/network_manager/rest_client.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:centavizers/services/health_service/health_connect_service.dart';
import 'package:permission_handler/permission_handler.dart';


class HealthCubit extends Cubit<HealthState> {
  static const int _requestDelayMs = 200;
  late HealthConnectService _healthConnectService;
  
  HealthCubit() : super(HealthState()) {
    _healthConnectService = HealthConnectService();
  }
  
  initialize(BuildContext cont) async {
    await _healthConnectService.initialize();
    await checkHealthConnectAvailability();
    await requestPermissionsAndFetchData(cont);
  }
  Future<void> checkHealthConnectAvailability() async {
    try {
        final isAvailable = await _healthConnectService.checkAvailability();
        emit(state.copyWith(
          isHealthConnectAvailable: isAvailable,
          errorMessage: '',
        ));
    } catch (e) {
      emit(state.copyWith(errorMessage: "Error checking Health Connect: $e"));
    }
  }


  Future<void> requestPermissionsAndFetchData(BuildContext cont) async {
    try {
      bool authorized = await _healthConnectService.requestPermissions();
      if (!authorized) {
        emit(state.copyWith(errorMessage: "Health data authorization denied"));
        return;
      }
      await fetchCurrentMonthData(cont);
    } catch (e) {
      emit(state.copyWith(errorMessage: "Error in permission request: $e"));
    }
  }


  fetchCurrentMonthData(BuildContext cont) async {
    emit(state.copyWith(isLoading: true, errorMessage: ''));
    DateTime now = DateTime.now();
    DateTime startDate = DateTime(now.year, now.month, now.day - 6, 0, 0, 0, 0);
    DateTime endDate = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
    
    try {
      // Use Health Connect service to fetch data
      List<Map<String, dynamic>> healthData = await _healthConnectService.fetchHealthData(
        startDate: startDate,
        endDate: endDate,
      );

      // Convert to the format expected by the UI
      List<Map<String, dynamic>> tempSteps = [];
      List<Map<String, dynamic>> tempDistance = [];
      List<Map<String, dynamic>> tempCalories = [];

      for (var dayData in healthData) {
        String date = dayData['date'];
        tempSteps.add({'date': date, 'steps': '${dayData['steps']}'});
        tempDistance.add({'date': date, 'distanceKm': '${dayData['distance']}'});
        tempCalories.add({'date': date, 'kal': '${dayData['calories']}'});
      }

      // Prepare params for API call
      var params = {
        "data": {
          'steps': tempSteps,
          'distance': tempDistance,
          'calories': tempCalories
        },
        "source": StorageHelper().getDeviceType() == "iOS" ? 'apple_healthkit' : "google_health_connect"
      };

      String jsonParams = json.encode(params);
      await RestClient.postSyncApi(jsonParams).then((value) {
        if(value.success == true) {
          cont.read<GetHealthDateCubit>().getHealthDate(showLoader : true);
          final now = DateTime.now();
          final DateTime maxDate = DateTime(now.year, now.month, now.day);
          final DateTime minDate = DateTime(now.year - 1, now.month, now.day);
          WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            cont.read<GraphCubit>().getWeekGraph(typeMode: "week");
            cont.read<BarChartCubit>().getBarChart(startDate: minDate.toString(), endDate: maxDate.toString());
          });
        }
      });

      emit(state.copyWith(
        dailySteps: tempSteps,
        dailyDistance: tempDistance,
        dailyCalories: tempCalories,
        isLoading: false,
        errorMessage: '',
      ));

    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: "Failed to fetch health data: $e",
      ));
    }
  }


//   fetchCurrentMonthData(BuildContext cont) async {
//   emit(state.copyWith(isLoading: true, errorMessage: ''));
//
//   DateTime now = DateTime.now();
//   DateTime startDate = DateTime(now.year, now.month, now.day - 6, 0, 0, 0, 0);
//   DateTime endDate = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
//   // DateTime startDate = now.subtract(Duration(days: 29)); // inclusive of today
//   // DateTime endDate = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
//
//
//   List<Map<String, dynamic>> tempSteps = [];
//   List<Map<String, dynamic>> tempDistance = [];
//   List<Map<String, dynamic>> tempCalories = [];
//
//   try {
//     DateTime currentDate = startDate;
//     while (currentDate.isBefore(endDate) || currentDate.isAtSameMomentAs(endDate)) {
//       DateTime dayStart = DateTime(currentDate.year, currentDate.month, currentDate.day);
//       DateTime dayEnd = dayStart.add(const Duration(days: 1));
//
//       try {
//         // Fetch steps data points
//         List<HealthDataPoint>? stepsData = await health.getHealthDataFromTypes(
//           startTime: dayStart,
//           endTime: dayEnd,
//           types: [HealthDataType.STEPS],
//           recordingMethodsToFilter: [RecordingMethod.automatic], // only automatic methods
//         );
//         printValue(stepsData, tag: stepsData.toString());
//
//         // Remove duplicates if needed
//         if (stepsData != null && stepsData.isNotEmpty) {
//           stepsData = health.removeDuplicates(stepsData);
//         }
//
//         // Debug: print unique sources for this day
//         final uniqueSources = stepsData?.map((e) => e.sourceName.toLowerCase()).toSet() ?? {};
//         print("Date: $dayStart, Step Sources:========> $uniqueSources");
//
//         int totalSteps = 0;
//         if (stepsData != null && stepsData.isNotEmpty) {
//           // print("🔹 Steps Data for ${dayStart.toIso8601String()}:");
//           // stepsData?.forEach((data) => print(data.toString()));
//           totalSteps = stepsData.fold(0, (sum, data) {
//             if (data.value is NumericHealthValue) {
//               // print('s1====>${data.sourceId.toLowerCase()}');
//               // print('s2====>${data.recordingMethod.toString().toLowerCase()}');
//               // Filter: only data from Apple Health source (for iOS)
//               if (Platform.isIOS) {
//                 final sourceId = data.sourceId.toLowerCase();
//                 final isAppleSource = sourceId.startsWith('com.apple.health') || sourceId.contains('iphone');
//                 final isAppleWatch = sourceId.contains('watch');
//                 final isAutomatic = data.recordingMethod == RecordingMethod.automatic;
//                 if (StorageHelper().getPref()) {
//                   if (!(isAppleWatch && isAutomatic)) return sum;
//                 } else {
//                   if (!(isAppleSource && isAutomatic)) return sum;
//                 }
//               }
//               // else if (Platform.isAndroid) {
//               //   print("data====>");
//               //   final sourceId = data.sourceId.toLowerCase();
//               //   final sourceName = data.sourceName.toLowerCase();
//               //   final isAutomatic = data.recordingMethod == RecordingMethod.automatic;
//               //   final isGoogleFit = sourceId.contains('google') || sourceName.contains('fit');
//               //   final isFromPhone = sourceName.contains('phone') || sourceId.contains('phone');
//               //   final isFromWatch = sourceName.contains('watch') || sourceId.contains('wear');
//               //
//               //   if (StorageHelper().getPref()) {
//               //     // If user prefers wearable (watch) data
//               //     if (!(isFromWatch && isAutomatic)) return sum;
//               //   } else {
//               //     // If user prefers phone data
//               //     if (!(isFromPhone && isAutomatic)) return sum;
//               //   }
//               // }
//               return sum + (data.value as NumericHealthValue).numericValue.toInt();
//
//             }
//             return sum;
//           });
//         }
//         else {totalSteps = 0;}
//
//         tempSteps.add({'date': '$dayStart', 'steps': '$totalSteps'});
//
//         await Future.delayed(const Duration(milliseconds: _requestDelayMs));
//
//         // Distance data
//         List<HealthDataPoint>? distanceData = await health.getHealthDataFromTypes(
//           startTime: dayStart,
//           endTime: dayEnd,
//           types: Platform.isAndroid
//               ? [HealthDataType.DISTANCE_DELTA]
//               : [HealthDataType.DISTANCE_WALKING_RUNNING],
//           recordingMethodsToFilter: [RecordingMethod.automatic],
//         );
//
//         double totalDistanceKm = 0;
//         if (distanceData != null && distanceData.isNotEmpty) {
//           distanceData = health.removeDuplicates(distanceData);
//           for (var data in distanceData) {
//             if (data.value is NumericHealthValue) {
//               final sourceId = data.sourceId.toLowerCase();
//               final isAppleSource = sourceId.startsWith('com.apple.health') || sourceId.contains('iphone');
//               final isAppleWatch = sourceId.contains('watch');
//               final isAutomatic = data.recordingMethod == RecordingMethod.automatic;
//               if (StorageHelper().getPref()) {
//                 if (!(isAppleWatch && isAutomatic)) continue;
//               } else {
//                 if (!(isAppleSource && isAutomatic)) continue;
//               }
//               totalDistanceKm += (data.value as NumericHealthValue).numericValue / 1000;
//             }
//           }
//         }
//         tempDistance.add({'date': '$dayStart', 'distanceKm': '${totalDistanceKm ?? 0}'});
//
//         await Future.delayed(const Duration(milliseconds: _requestDelayMs));
//
//         // Calories data (Active Energy Burned)
//         List<HealthDataPoint>? caloriesData = await health.getHealthDataFromTypes(
//           startTime: dayStart,
//           endTime: dayEnd,
//           types: [HealthDataType.ACTIVE_ENERGY_BURNED],
//           recordingMethodsToFilter: [RecordingMethod.automatic],
//         );
//
//         double totalCalories = 0.0;
//         if (caloriesData != null && caloriesData.isNotEmpty) {
//           caloriesData = health.removeDuplicates(caloriesData);
//           for (var data in caloriesData) {
//             if (data.value is NumericHealthValue) {
//               final sourceId = data.sourceId.toLowerCase();
//               final isAppleSource = sourceId.startsWith('com.apple.health') || sourceId.contains('iphone');
//               final isAppleWatch = sourceId.contains('watch');
//               final isAutomatic = data.recordingMethod == RecordingMethod.automatic;
//               if (StorageHelper().getPref()) {
//                 if (!(isAppleWatch && isAutomatic))  continue;
//               } else {
//                 if (!(isAppleSource && isAutomatic))  continue;
//               }
//               totalCalories += (data.value as NumericHealthValue).numericValue;
//             }
//           }
//         }
//         tempCalories.add({'date': '$dayStart', 'kal': '${totalCalories.round()}'});
//
//         await Future.delayed(const Duration(milliseconds: _requestDelayMs));
//       } catch (e) {
//         tempSteps.add({'date': '$dayStart', 'steps': '0'});
//         tempDistance.add({'date': '$dayStart', 'distanceKm': '0'});
//         tempCalories.add({'date': '$dayStart', 'kal': '0'});
//       }
//       currentDate = currentDate.add(const Duration(days: 1));
//     }
//
//     // Prepare params for your API call
//     var params = {
//       "data": {
//         'steps': tempSteps,
//         'distance': tempDistance,
//         'calories': tempCalories,
//       },
//       "source": StorageHelper().getDeviceType() == "iOS" ? 'apple_healthkit' : "google_fit"
//     };
//
//     String jsonParams = json.encode(params);
//     await RestClient.postSyncApi(jsonParams).then((value) {
//       if (value.success == true) {
//         cont.read<GetHealthDateCubit>().getHealthDate(showLoader: true);
//         final now = DateTime.now();
//         final DateTime maxDate = DateTime(now.year, now.month, now.day);
//         final DateTime minDate = DateTime(now.year - 1, now.month, now.day);
//         WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//           cont.read<GraphCubit>().getWeekGraph(typeMode: "week");
//           cont.read<BarChartCubit>().getBarChart(startDate: minDate.toString(), endDate: maxDate.toString());
//         });
//       }
//     });
//
//     emit(state.copyWith(
//       dailySteps: tempSteps,
//       dailyDistance: tempDistance,
//       dailyCalories: tempCalories,
//       isLoading: false,
//       errorMessage: '',
//     ));
//   } catch (e) {
//     emit(state.copyWith(
//       isLoading: false,
//       errorMessage: "Failed to fetch health data: $e",
//     ));
//   }
// }




}



// selectOption(){StorageHelper().setPref(true);}

Future<bool?> showSelectionPopup(BuildContext context, {
  VoidCallback? allDataOnPress,
  VoidCallback? onlyWatchOnPress
}) {
  return showCupertinoDialog<bool>(
    context: context,
    builder: (BuildContext context) {
      return CupertinoAlertDialog(
        title: const Text('Select Option'),
        actions: [
          CupertinoDialogAction(
            onPressed: () {
              if (allDataOnPress != null) {
                allDataOnPress();
              } else {
                StorageHelper().setPref(false);
              }
              Navigator.of(context).pop(false);
            },
            child: const Text('all data'),
          ),
          CupertinoDialogAction(
            onPressed: () {
              if (onlyWatchOnPress != null) {
                onlyWatchOnPress();
              } else {
                StorageHelper().setPref(true);
              }
              Navigator.of(context).pop(true);
            },
            child: const Text('only watch data'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            child: const Text('Cancel'),
            onPressed: () {
              StorageHelper().setPref(false);
              Navigator.of(context).pop(null);
            },
          ),
        ],
      );
    },
  );
}

