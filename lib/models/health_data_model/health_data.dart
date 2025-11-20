class HealthDataModel {
  final DateTime date;
  final int steps;
  final double sleepHours;
  final double distanceKm;

  HealthDataModel({
    required this.date,
    this.steps = 0,
    this.sleepHours = 0.0,
    this.distanceKm = 0.0,
  });

  Map<String, dynamic> toJson() => {
    'date': date,
    'steps': steps,
    'sleepHours': sleepHours,
    'distanceKm': distanceKm,
  };
}