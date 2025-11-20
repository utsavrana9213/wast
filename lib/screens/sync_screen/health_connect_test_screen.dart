import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubits/HealthCubit/health_cubit.dart';
import '../../cubits/HealthCubit/health_state.dart';
import '../../services/health_service/health_background_service.dart';
import '../../services/health_service/health_connect_service.dart';

class HealthConnectTestScreen extends StatefulWidget {
  const HealthConnectTestScreen({super.key});

  @override
  State<HealthConnectTestScreen> createState() => _HealthConnectTestScreenState();
}

class _HealthConnectTestScreenState extends State<HealthConnectTestScreen> {
  final HealthConnectService _healthService = HealthConnectService();
  String _status = 'Not initialized';
  List<Map<String, dynamic>> _healthData = [];

  @override
  void initState() {
    super.initState();
    _initializeHealthConnect();
  }

  Future<void> _initializeHealthConnect() async {
    try {
      setState(() => _status = 'Initializing...');
      
      await _healthService.initialize();
      
      bool isAvailable = await _healthService.checkAvailability();
      setState(() => _status = 'Available: $isAvailable');
      
      if (isAvailable) {
        bool isAuthorized = await _healthService.isAuthorized();
        setState(() => _status = 'Authorized: $isAuthorized');
        
        if (!isAuthorized) {
          bool permissionsGranted = await _healthService.requestPermissions();
          setState(() => _status = 'Permissions granted: $permissionsGranted');
        }
      }
    } catch (e) {
      setState(() => _status = 'Error: $e');
    }
  }

  Future<void> _fetchHealthData() async {
    try {
      setState(() => _status = 'Fetching data...');
      
      final now = DateTime.now();
      final lastWeek = now.subtract(const Duration(days: 7));
      
      final data = await _healthService.fetchHealthData(
        startDate: lastWeek,
        endDate: now,
      );
      
      setState(() {
        _healthData = data;
        _status = 'Data fetched: ${data.length} days';
      });
    } catch (e) {
      setState(() => _status = 'Error fetching data: $e');
    }
  }

  Future<void> _triggerBackgroundSync() async {
    try {
      setState(() => _status = 'Triggering background sync...');
      await HealthBackgroundService.triggerManualSync();
      setState(() => _status = 'Background sync triggered');
    } catch (e) {
      setState(() => _status = 'Error triggering sync: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Connect Test'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Status:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(_status, style: const TextStyle(fontSize: 14)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _initializeHealthConnect,
              child: const Text('Initialize Health Connect'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _fetchHealthData,
              child: const Text('Fetch Health Data'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _triggerBackgroundSync,
              child: const Text('Trigger Background Sync'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text('Health Data:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _healthData.length,
                        itemBuilder: (context, index) {
                          final data = _healthData[index];
                          return ListTile(
                            title: Text('Date: ${data['date']}'),
                            subtitle: Text('Steps: ${data['steps']}, Distance: ${data['distance'].toStringAsFixed(2)}km, Calories: ${data['calories']}'),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<HealthCubit, HealthState>(
              builder: (context, state) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('HealthCubit Status:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text('Loading: ${state.isLoading}'),
                        Text('Steps: ${state.dailySteps.isNotEmpty ? state.dailySteps.last['steps'] ?? "0" : "0"}'),
                        Text('Distance: ${state.dailyDistance.isNotEmpty ? state.dailyDistance.last['distanceKm'] ?? "0.00" : "0.00"} km'),
                        Text('Calories: ${state.dailyCalories.isNotEmpty ? state.dailyCalories.last['kal'] ?? "0" : "0"}'),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}