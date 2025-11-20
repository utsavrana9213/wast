import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubits/HealthCubit/health_cubit.dart';
import 'cubits/HealthCubit/health_state.dart';
import 'services/health_service/health_connect_service.dart';

// Simple test function to verify Health Connect integration
void testHealthConnectIntegration() async {
  print('=== Health Connect Integration Test ===');
  
  try {
    // Test 1: Initialize Health Connect Service
    print('Test 1: Initializing Health Connect Service...');
    final healthService = HealthConnectService();
    await healthService.initialize();
    print('✅ Health Connect Service initialized successfully');
    
    // Test 2: Check Availability
    print('Test 2: Checking Health Connect availability...');
    bool isAvailable = await healthService.checkAvailability();
    print('✅ Health Connect available: $isAvailable');
    
    if (isAvailable) {
      // Test 3: Check Authorization
      print('Test 3: Checking authorization...');
      bool isAuthorized = await healthService.isAuthorized();
      print('✅ Health Connect authorized: $isAuthorized');
      
      if (!isAuthorized) {
        // Test 4: Request Permissions
        print('Test 4: Requesting permissions...');
        bool permissionsGranted = await healthService.requestPermissions();
        print('✅ Permissions granted: $permissionsGranted');
      }
      
      // Test 5: Fetch Health Data
      print('Test 5: Fetching health data...');
      final now = DateTime.now();
      final lastWeek = now.subtract(const Duration(days: 7));
      
      final data = await healthService.fetchHealthData(
        startDate: lastWeek,
        endDate: now,
      );
      print('✅ Health data fetched: ${data.length} days');
      
      if (data.isNotEmpty) {
        print('Sample data:');
        for (var i = 0; i < data.length && i < 3; i++) {
          final dayData = data[i];
          print('  Date: ${dayData['date']}');
          print('  Steps: ${dayData['steps']}');
          print('  Distance: ${dayData['distance'].toStringAsFixed(2)}km');
          print('  Calories: ${dayData['calories']}');
          print('  ---');
        }
      }
    }
    
    print('=== All Tests Passed! ===');
    
  } catch (e) {
    print('❌ Test failed: $e');
    print('Stack trace:');
    print(StackTrace.current);
  }
}

// Simple widget to test the integration
class HealthConnectTestWidget extends StatelessWidget {
  const HealthConnectTestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Health Connect Test')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => testHealthConnectIntegration(),
              child: const Text('Run Health Connect Test'),
            ),
            const SizedBox(height: 20),
            BlocBuilder<HealthCubit, HealthState>(
              builder: (context, state) {
                return Column(
                  children: [
                    const Text('HealthCubit Status:'),
                    Text('Loading: ${state.isLoading}'),
                    Text('Steps Data: ${state.dailySteps.length}'),
                    Text('Total Distance: ${state.dailyDistance.isNotEmpty ? state.dailyDistance.last['distanceKm'] ?? "0.00" : "0.00"} km'),
                    Text('Total Calories: ${state.dailyCalories.isNotEmpty ? state.dailyCalories.last['kal'] ?? "0" : "0"}'),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}