import 'dart:convert';
import 'dart:io';
import 'package:centavizers/helpers/storage_helper.dart';
import 'package:centavizers/network_manager/rest_client.dart';
import 'package:centavizers/services/health_service/health_connect_service.dart';
import 'package:workmanager/workmanager.dart';

class HealthBackgroundService {
  static const String _healthSyncTask = "health_connect_sync";
  static const String _healthPeriodicTask = "health_connect_periodic_sync";
  
  static Future<void> initialize() async {
    await Workmanager().initialize(callbackDispatcher, isInDebugMode: false);
  }

  static Future<void> registerPeriodicHealthSync() async {
    // Register a periodic task that runs every 15 minutes (minimum interval)
    Workmanager().registerPeriodicTask(
      _healthPeriodicTask,
      _healthPeriodicTask,
      frequency: const Duration(minutes: 15),
      constraints: Constraints(
        networkType: NetworkType.connected,
        requiresBatteryNotLow: true,
        requiresStorageNotLow: false,
      ),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.replace,
      // For Android 12+ foreground service support
      backoffPolicy: BackoffPolicy.exponential,
      backoffPolicyDelay: const Duration(minutes: 1),
    );
  }

  static void cancelHealthSync() {
    Workmanager().cancelByUniqueName(_healthPeriodicTask);
  }

  static void callbackDispatcher() {
    Workmanager().executeTask((task, inputData) async {
      try {
        switch (task) {
          case _healthSyncTask:
          case _healthPeriodicTask:
            await _syncHealthData();
            break;
        }
        return true;
      } catch (e) {
        print('Background health sync error: $e');
        return false;
      }
    });
  }

  static Future<void> _syncHealthData() async {
    try {
      // Check if user is logged in
      final token = StorageHelper().getUserBearerToken();
      if (token.isEmpty) {
        print('No user token found, skipping health sync');
        return;
      }

      // Initialize health service
      final healthService = HealthConnectService();
      await healthService.initialize();

      // Check if Health Connect is available and authorized
      bool isAuthorized = await healthService.isAuthorized();
      if (!isAuthorized) {
        print('Health Connect not authorized, skipping sync');
        return;
      }

      // Request permissions if not authorized
      bool permissionsGranted = await healthService.requestPermissions();
      if (!permissionsGranted) {
        print('Health Connect permissions denied, skipping sync');
        return;
      }

      // Get last sync date
      final lastSyncDate = StorageHelper().getLastHealthSyncDate();
      final now = DateTime.now();
      
      // If no last sync date, sync last 7 days
      final startDate = lastSyncDate ?? now.subtract(const Duration(days: 7));
      final endDate = now;

      // Fetch health data
      final healthData = await healthService.fetchHealthData(
        startDate: startDate,
        endDate: endDate,
      );

      if (healthData.isEmpty) {
        print('No health data to sync');
        return;
      }

      // Prepare data for API
      final syncData = {
        "healthData": healthData.map((data) => {
          "date": data['date'],
          "steps": data['steps'],
          "distance": data['distance'],
          "calories": data['calories'],
          "source": Platform.isIOS ? "apple_healthkit" : "google_health_connect",
        }).toList(),
      };

      // Send to backend
      final response = await RestClient.postSyncApi(json.encode(syncData));
      
      if (response.success == true) {
        // Update last sync date
        StorageHelper().setLastHealthSyncDate(now);
        print('Health data synced successfully');
      } else {
        print('Failed to sync health data: ${response.message}');
      }
    } catch (e) {
      print('Error syncing health data in background: $e');
    }
  }

  // Manual sync trigger
  static Future<void> triggerManualSync() async {
    try {
      await Workmanager().registerOneOffTask(
        _healthSyncTask,
        _healthSyncTask,
        constraints: Constraints(
          networkType: NetworkType.connected,
          requiresBatteryNotLow: false,
          requiresStorageNotLow: false,
        ),
      );
    } catch (e) {
      print('Error triggering manual health sync: $e');
    }
  }
}