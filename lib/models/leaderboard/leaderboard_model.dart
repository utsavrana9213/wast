class LeaderboardModel {
  final bool success;
  final int status;
  final String message;
  final LeaderboardData data;

  LeaderboardModel({
    required this.success,
    required this.status,
    required this.message,
    required this.data,
  });

  factory LeaderboardModel.fromJson(Map<String, dynamic> json) => LeaderboardModel(
        success: json['success'] ?? false,
        status: json['status'] ?? 0,
        message: json['message'] ?? '',
        data: LeaderboardData.fromJson(json['data'] ?? <String, dynamic>{}),
      );
}

class LeaderboardData {
  final PowerRankings powerRankings;
  final OtherCompetitors otherCompetitors;
  final YourPerformance yourPerformance;
  final WeeklyProgress weeklyProgress;

  LeaderboardData({
    required this.powerRankings,
    required this.otherCompetitors,
    required this.yourPerformance,
    required this.weeklyProgress,
  });

  factory LeaderboardData.fromJson(Map<String, dynamic> json) => LeaderboardData(
        powerRankings: PowerRankings.fromJson(json['power_rankings'] ?? <String, dynamic>{}),
        otherCompetitors: OtherCompetitors.fromJson(json['other_competitors'] ?? <String, dynamic>{}),
        yourPerformance: YourPerformance.fromJson(json['your_performance'] ?? <String, dynamic>{}),
        weeklyProgress: WeeklyProgress.fromJson(json['weekly_progress'] ?? <String, dynamic>{}),
      );
}

class PowerRankings {
  final List<PowerEntry> steps;
  final List<PowerEntry> distance;
  final List<PowerEntry> calories;

  PowerRankings({
    required this.steps,
    required this.distance,
    required this.calories,
  });

  factory PowerRankings.fromJson(Map<String, dynamic> json) => PowerRankings(
        steps: (json['steps'] as List? ?? []).map((e) => PowerEntry.fromJson(e)).toList(),
        distance: (json['distance'] as List? ?? []).map((e) => PowerEntry.fromJson(e)).toList(),
        calories: (json['calories'] as List? ?? []).map((e) => PowerEntry.fromJson(e)).toList(),
      );
}

class PowerEntry {
  final String id;
  final String name;
  final String shortName;
  final int? steps;
  final double? distance;
  final int? calories;
  final int rank;
  final bool me;

  PowerEntry({
    required this.id,
    required this.name,
    required this.shortName,
    this.steps,
    this.distance,
    this.calories,
    required this.rank,
    required this.me,
  });

  factory PowerEntry.fromJson(Map<String, dynamic> json) => PowerEntry(
        id: json['_id'] ?? '',
        name: json['name'] ?? '',
        shortName: json['shortName'] ?? '',
        steps: json['steps'] is int ? json['steps'] as int : null,
        distance: (json['distance'] as num?)?.toDouble(),
        calories: json['calories'] is int ? json['calories'] as int : null,
        rank: json['rank'] ?? 0,
        me: json['me'] ?? false,
      );
}

class OtherCompetitors {
  final List<OtherEntry> steps;
  final List<OtherEntry> distance;
  final List<OtherEntry> calories;

  OtherCompetitors({
    required this.steps,
    required this.distance,
    required this.calories,
  });

  factory OtherCompetitors.fromJson(Map<String, dynamic> json) => OtherCompetitors(
        steps: (json['steps'] as List? ?? []).map((e) => OtherEntry.fromJson(e)).toList(),
        distance: (json['distance'] as List? ?? []).map((e) => OtherEntry.fromJson(e)).toList(),
        calories: (json['calories'] as List? ?? []).map((e) => OtherEntry.fromJson(e)).toList(),
      );
}

class OtherEntry {
  final String id;
  final String name;
  final String shortName;
  final int rank;
  final int? steps;
  final double? distance;
  final int? calories;
  final bool me;
  final double percentageValue;
  final String percentageType; // up | down | neutral
  final double percentage;

  OtherEntry({
    required this.id,
    required this.name,
    required this.shortName,
    required this.rank,
    this.steps,
    this.distance,
    this.calories,
    required this.me,
    required this.percentageValue,
    required this.percentageType,
    required this.percentage,
  });

  factory OtherEntry.fromJson(Map<String, dynamic> json) => OtherEntry(
        id: json['_id'] ?? '',
        name: json['name'] ?? '',
        shortName: json['shortName'] ?? '',
        rank: json['rank'] ?? 0,
        steps: json['steps'] is int ? json['steps'] as int : null,
        distance: (json['distance'] as num?)?.toDouble(),
        calories: json['calories'] is int ? json['calories'] as int : null,
        me: json['me'] ?? false,
        percentageValue: (json['percentageValue'] as num?)?.toDouble() ?? 0.0,
        percentageType: json['percentageType'] ?? 'neutral',
        percentage: (json['percentage'] as num?)?.toDouble() ?? 0.0,
      );
}

class YourPerformance {
  final int steps;
  final double distance;
  final double calories;

  YourPerformance({
    required this.steps,
    required this.distance,
    required this.calories,
  });

  factory YourPerformance.fromJson(Map<String, dynamic> json) => YourPerformance(
        steps: (json['steps'] ?? 0) as int,
        distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
        calories: (json['calories'] as num?)?.toDouble() ?? 0.0,
      );
}

class WeeklyProgress {
  final ProgressItem steps;
  final ProgressItem distance;
  final ProgressItem calories;

  WeeklyProgress({
    required this.steps,
    required this.distance,
    required this.calories,
  });

  factory WeeklyProgress.fromJson(Map<String, dynamic> json) => WeeklyProgress(
        steps: ProgressItem.fromJson(json['steps'] ?? <String, dynamic>{}),
        distance: ProgressItem.fromJson(json['distance'] ?? <String, dynamic>{}),
        calories: ProgressItem.fromJson(json['calories'] ?? <String, dynamic>{}),
      );
}

class ProgressItem {
  final num value;
  final num percentage;
  final String type; // up | down | neutral

  ProgressItem({
    required this.value,
    required this.percentage,
    required this.type,
  });

  factory ProgressItem.fromJson(Map<String, dynamic> json) => ProgressItem(
        value: json['value'] ?? 0,
        percentage: json['percentage'] ?? 0,
        type: json['type'] ?? 'neutral',
      );
}


