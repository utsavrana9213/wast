class HealthState {
  final List<Map<String, dynamic>> dailySteps;
  // final List<Map<String, dynamic>> dailySleep;
  final List<Map<String, dynamic>> dailyDistance;
  // final List<Map<String, dynamic>> dailyHeart;
  final List<Map<String, dynamic>> dailyCalories;
  final bool isLoading;
  final bool isHealthConnectAvailable;
  final bool isHealthKitAvailable;
  final String? errorMessage;

  HealthState({
    this.dailySteps = const [],
    // this.dailySleep = const [],
    this.dailyDistance = const [],
    // this.dailyHeart = const [],
    this.dailyCalories = const [],
    this.isLoading = false,
    this.isHealthConnectAvailable = false,
    this.isHealthKitAvailable = false,
    this.errorMessage,
  });

  HealthState copyWith({
    List<Map<String, dynamic>>? dailySteps,
    // List<Map<String, dynamic>>? dailySleep,
    List<Map<String, dynamic>>? dailyDistance,
    // List<Map<String, dynamic>>? dailyHeart,
    List<Map<String, dynamic>>? dailyCalories,
    bool? isLoading,
    bool? isHealthConnectAvailable,
    bool? isHealthKitAvailable,
    required String errorMessage,
  }) {
    return HealthState(
      dailySteps: dailySteps ?? this.dailySteps,
      // dailySleep: dailySleep ?? this.dailySleep,
      dailyDistance: dailyDistance ?? this.dailyDistance,
      // dailyHeart: dailyHeart ?? this.dailyHeart,
      dailyCalories: dailyCalories ?? this.dailyCalories,
      isLoading: isLoading ?? this.isLoading,
      isHealthConnectAvailable: isHealthConnectAvailable ?? this.isHealthConnectAvailable,
      isHealthKitAvailable: isHealthKitAvailable ?? this.isHealthConnectAvailable,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

// abstract class HealthDataState {}
//
// class HealthDataInitial extends HealthDataState {}
//
// class HealthDataLoading extends HealthDataState {}
//
// class HealthDataLoaded extends HealthDataState {
//   final List<HealthDataModel> data;
//
//   HealthDataLoaded(this.data);
// }
//
// class HealthDataError extends HealthDataState {
//   final String message;
//
//   HealthDataError(this.message);
// }