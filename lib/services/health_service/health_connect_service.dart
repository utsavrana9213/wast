import 'dart:io';
import 'package:flutter/material.dart';
import 'package:health/health.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:centavizers/helpers/storage_helper.dart';

class HealthConnectService {
  late Health health;
  bool _isInitialized = false;

  HealthConnectService() {
    health = Health();
  }

  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      health.configure();
      _isInitialized = true;
    } catch (e) {
      print('Error initializing Health Connect: $e');
      rethrow;
    }
  }

  Future<bool> checkAvailability() async {
    try {
      final types = Platform.isAndroid
          ? [HealthDataType.STEPS, HealthDataType.DISTANCE_DELTA, HealthDataType.ACTIVE_ENERGY_BURNED]
          : [HealthDataType.STEPS, HealthDataType.DISTANCE_WALKING_RUNNING, HealthDataType.ACTIVE_ENERGY_BURNED];

      final isAvailable = await health.requestAuthorization(
        types,
        permissions: [HealthDataAccess.READ, HealthDataAccess.READ, HealthDataAccess.READ],
      );
      return isAvailable;
    } catch (e) {
      print('Error checking Health Connect availability: $e');
      return false;
    }
  }

  Future<bool> requestPermissions() async {
    try {
      // Request Android-specific permissions
      if (Platform.isAndroid) {
        Map<Permission, PermissionStatus> statuses = await [
          Permission.activityRecognition,
          Permission.locationWhenInUse,
          Permission.sensors
        ].request();

        if (statuses.containsKey(Permission.activityRecognition) && 
            statuses[Permission.activityRecognition]!.isDenied) {
          return false;
        }
      }

      // Request health data permissions
      List<HealthDataType> types = Platform.isAndroid
          ? [HealthDataType.STEPS, HealthDataType.DISTANCE_DELTA, HealthDataType.ACTIVE_ENERGY_BURNED]
          : [HealthDataType.STEPS, HealthDataType.DISTANCE_WALKING_RUNNING, HealthDataType.ACTIVE_ENERGY_BURNED];

      bool authorized = await health.requestAuthorization(
        types,
        permissions: [HealthDataAccess.READ, HealthDataAccess.READ, HealthDataAccess.READ],
      );

      return authorized;
    } catch (e) {
      print('Error requesting permissions: $e');
      return false;
    }
  }

  Future<bool> requestPermissionsWithRationale(BuildContext context) async {
    try {
      // Show rationale for Android permissions
      if (Platform.isAndroid) {
        // Check if we need to show rationale
        bool showActivityRecognitionRationale = await Permission.activityRecognition.shouldShowRequestRationale;
        
        if (showActivityRecognitionRationale) {
          // You can show a custom dialog here explaining why you need these permissions
          print('Showing permission rationale for activity recognition');
        }
      }

      return await requestPermissions();
    } catch (e) {
      print('Error requesting permissions with rationale: $e');
      return false;
    }
  }

  Future<bool> isAuthorized() async {
    try {
      final types = Platform.isAndroid
          ? [HealthDataType.STEPS, HealthDataType.DISTANCE_DELTA, HealthDataType.ACTIVE_ENERGY_BURNED]
          : [HealthDataType.STEPS, HealthDataType.DISTANCE_WALKING_RUNNING, HealthDataType.ACTIVE_ENERGY_BURNED];

      return await health.requestAuthorization(types);
    } catch (e) {
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> fetchHealthData({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    List<Map<String, dynamic>> dailyData = [];

    try {
      DateTime currentDate = startDate;
      while (currentDate.isBefore(endDate) || currentDate.isAtSameMomentAs(endDate)) {
        DateTime dayStart = DateTime(currentDate.year, currentDate.month, currentDate.day);
        DateTime dayEnd = dayStart.add(const Duration(days: 1));

        // Fetch steps data
        int steps = await _fetchStepsData(dayStart, dayEnd);
        
        // Fetch distance data
        double distance = await _fetchDistanceData(dayStart, dayEnd);
        
        // Fetch calories data
        double calories = await _fetchCaloriesData(dayStart, dayEnd);

        dailyData.add({
          'date': dayStart.toIso8601String().split('T')[0],
          'steps': steps,
          'distance': distance,
          'calories': calories.round(),
        });

        currentDate = currentDate.add(const Duration(days: 1));
      }
    } catch (e) {
      print('Error fetching health data: $e');
      rethrow;
    }

    return dailyData;
  }

  Future<int> _fetchStepsData(DateTime dayStart, DateTime dayEnd) async {
    try {
      List<HealthDataPoint>? stepsData = await health.getHealthDataFromTypes(
        startTime: dayStart,
        endTime: dayEnd,
        types: [HealthDataType.STEPS],
        recordingMethodsToFilter: [RecordingMethod.automatic],
      );

      if (stepsData == null || stepsData.isEmpty) return 0;

      // Remove duplicates and prioritize watch data
      stepsData = health.removeDuplicates(stepsData);
      
      Map<String, List<HealthDataPoint>> groupedSteps = {};
      for (var data in stepsData) {
        String timestampKey = data.dateFrom.toIso8601String();
        if (!groupedSteps.containsKey(timestampKey)) {
          groupedSteps[timestampKey] = [];
        }
        groupedSteps[timestampKey]!.add(data);
      }

      int totalSteps = 0;
      groupedSteps.forEach((key, dataPoints) {
        HealthDataPoint? watchData;
        HealthDataPoint? phoneData;
        
        for (var data in dataPoints) {
          final source = data.sourceName.toLowerCase();
          final isWatch = source.contains("watch");
          final isPhone = source.contains("iphone") || source.contains("phone");
          final isAutomatic = data.recordingMethod == RecordingMethod.automatic;
          
          if (StorageHelper().getPref()) {
            if (!(isWatch && isAutomatic)) continue;
          }
          
          if (isWatch) {
            watchData = data;
          } else if (isPhone) {
            phoneData = data;
          }
        }
        
        if (watchData != null) {
          totalSteps += (watchData.value as NumericHealthValue).numericValue.toInt();
        } else if (phoneData != null) {
          totalSteps += (phoneData.value as NumericHealthValue).numericValue.toInt();
        }
      });

      return totalSteps;
    } catch (e) {
      print('Error fetching steps data: $e');
      return 0;
    }
  }

  Future<double> _fetchDistanceData(DateTime dayStart, DateTime dayEnd) async {
    try {
      List<HealthDataType> distanceTypes = Platform.isAndroid
          ? [HealthDataType.DISTANCE_DELTA]
          : [HealthDataType.DISTANCE_WALKING_RUNNING];

      List<HealthDataPoint>? distanceData = await health.getHealthDataFromTypes(
        startTime: dayStart,
        endTime: dayEnd,
        types: distanceTypes,
        recordingMethodsToFilter: [RecordingMethod.automatic],
      );

      if (distanceData == null || distanceData.isEmpty) return 0.0;

      distanceData = health.removeDuplicates(distanceData);
      
      double totalDistanceKm = 0.0;
      for (var data in distanceData) {
        if (data.value is NumericHealthValue) {
          final sourceId = data.sourceId.toLowerCase();
          final isAppleSource = sourceId.startsWith('com.apple.health') || 
                                sourceId.contains('iphone') || 
                                sourceId.contains('watch');
          final isAutomatic = data.recordingMethod == RecordingMethod.automatic;
          
          if (StorageHelper().getPref()) {
            if (!(sourceId.contains('watch') && isAutomatic)) continue;
          } else {
            if (!(isAppleSource && isAutomatic)) continue;
          }
          
          totalDistanceKm += (data.value as NumericHealthValue).numericValue / 1000; // Convert to km
        }
      }

      return totalDistanceKm;
    } catch (e) {
      print('Error fetching distance data: $e');
      return 0.0;
    }
  }

  Future<double> _fetchCaloriesData(DateTime dayStart, DateTime dayEnd) async {
    try {
      List<HealthDataPoint>? caloriesData = await health.getHealthDataFromTypes(
        startTime: dayStart,
        endTime: dayEnd,
        types: [HealthDataType.ACTIVE_ENERGY_BURNED],
        recordingMethodsToFilter: [RecordingMethod.automatic],
      );

      if (caloriesData == null || caloriesData.isEmpty) return 0.0;

      caloriesData = health.removeDuplicates(caloriesData);
      
      double totalCalories = 0.0;
      for (var data in caloriesData) {
        if (data.value is NumericHealthValue) {
          final sourceId = data.sourceId.toLowerCase();
          final isAppleSource = sourceId.startsWith('com.apple.health') || 
                                sourceId.contains('iphone') || 
                                sourceId.contains('watch');
          final isAutomatic = data.recordingMethod == RecordingMethod.automatic;
          
          if (StorageHelper().getPref()) {
            if (!(sourceId.contains('watch') && isAutomatic)) continue;
          } else {
            if (!(isAppleSource && isAutomatic)) continue;
          }
          
          totalCalories += (data.value as NumericHealthValue).numericValue;
        }
      }

      return totalCalories;
    } catch (e) {
      print('Error fetching calories data: $e');
      return 0.0;
    }
  }

  Future<void> close() async {
    _isInitialized = false;
  }
}