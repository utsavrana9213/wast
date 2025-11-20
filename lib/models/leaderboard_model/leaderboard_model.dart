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

  factory LeaderboardModel.fromJson(Map<String, dynamic> json) {
    return LeaderboardModel(
      success: json['success'] ?? false,
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: LeaderboardData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'status': status,
      'message': message,
      'data': data.toJson(),
    };
  }
}

class LeaderboardData {
  final PowerRankings powerRankings;
  final OtherCompetitors otherCompetitors;
  final YourPerformance yourPerformance;
  final WeeklyProgress weeklyProgress;
  final Period period;
  final List<String> debugCurrentWeekUsers;
  final Counts counts;

  LeaderboardData({
    required this.powerRankings,
    required this.otherCompetitors,
    required this.yourPerformance,
    required this.weeklyProgress,
    required this.period,
    required this.debugCurrentWeekUsers,
    required this.counts,
  });

  factory LeaderboardData.fromJson(Map<String, dynamic> json) {
    return LeaderboardData(
      powerRankings: PowerRankings.fromJson(json['power_rankings'] ?? {}),
      otherCompetitors: OtherCompetitors.fromJson(json['other_competitors'] ?? {}),
      yourPerformance: YourPerformance.fromJson(json['your_performance'] ?? {}),
      weeklyProgress: WeeklyProgress.fromJson(json['weekly_progress'] ?? {}),
      period: Period.fromJson(json['period'] ?? {}),
      debugCurrentWeekUsers: List<String>.from(json['debug_currentWeekUsers'] ?? []),
      counts: Counts.fromJson(json['counts'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'power_rankings': powerRankings.toJson(),
      'other_competitors': otherCompetitors.toJson(),
      'your_performance': yourPerformance.toJson(),
      'weekly_progress': weeklyProgress.toJson(),
      'period': period.toJson(),
      'debug_currentWeekUsers': debugCurrentWeekUsers,
      'counts': counts.toJson(),
    };
  }
}

class PowerRankings {
  final List<LeaderboardUser> steps;
  final List<LeaderboardUser> distance;
  final List<LeaderboardUser> calories;

  PowerRankings({
    required this.steps,
    required this.distance,
    required this.calories,
  });

  factory PowerRankings.fromJson(Map<String, dynamic> json) {
    return PowerRankings(
      steps: (json['steps'] as List<dynamic>?)
          ?.map((e) => LeaderboardUser.fromJson(e))
          .toList() ?? [],
      distance: (json['distance'] as List<dynamic>?)
          ?.map((e) => LeaderboardUser.fromJson(e))
          .toList() ?? [],
      calories: (json['calories'] as List<dynamic>?)
          ?.map((e) => LeaderboardUser.fromJson(e))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'steps': steps.map((e) => e.toJson()).toList(),
      'distance': distance.map((e) => e.toJson()).toList(),
      'calories': calories.map((e) => e.toJson()).toList(),
    };
  }
}

class LeaderboardUser {
  final String id;
  final String name;
  final String shortName;
  final int? steps;
  final double? distance;
  final int? calories;
  final int rank;
  final bool me;

  LeaderboardUser({
    required this.id,
    required this.name,
    required this.shortName,
    this.steps,
    this.distance,
    this.calories,
    required this.rank,
    required this.me,
  });

  factory LeaderboardUser.fromJson(Map<String, dynamic> json) {
    return LeaderboardUser(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      shortName: json['shortName'] ?? '',
      steps: json['steps'],
      distance: json['distance']?.toDouble(),
      calories: json['calories'],
      rank: json['rank'] ?? 0,
      me: json['me'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'shortName': shortName,
      'steps': steps,
      'distance': distance,
      'calories': calories,
      'rank': rank,
      'me': me,
    };
  }

  // Helper method to get formatted score based on type
  String getFormattedScore(String type) {
    switch (type.toLowerCase()) {
      case 'steps':
        return steps != null ? steps.toString() : '0';
      case 'distance':
        return distance != null ? '${distance!.toStringAsFixed(2)} km' : '0.00 km';
      case 'calories':
        return calories != null ? calories.toString() : '0';
      default:
        return '0';
    }
  }

  // Helper method to get initials from name
  String getInitials() {
    if (shortName.isNotEmpty) return shortName;
    
    List<String> nameParts = name.split(' ');
    if (nameParts.length >= 2) {
      return '${nameParts[0][0]}${nameParts[1][0]}'.toUpperCase();
    } else if (nameParts.isNotEmpty) {
      return nameParts[0].substring(0, 1).toUpperCase();
    }
    return 'U';
  }
}

class OtherCompetitors {
  final List<dynamic> steps;
  final List<dynamic> distance;
  final List<dynamic> calories;

  OtherCompetitors({
    required this.steps,
    required this.distance,
    required this.calories,
  });

  factory OtherCompetitors.fromJson(Map<String, dynamic> json) {
    return OtherCompetitors(
      steps: json['steps'] ?? [],
      distance: json['distance'] ?? [],
      calories: json['calories'] ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'steps': steps,
      'distance': distance,
      'calories': calories,
    };
  }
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

  factory YourPerformance.fromJson(Map<String, dynamic> json) {
    return YourPerformance(
      steps: json['steps'] ?? 0,
      distance: (json['distance'] ?? 0.0).toDouble(),
      calories: (json['calories'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'steps': steps,
      'distance': distance,
      'calories': calories,
    };
  }

  // Helper methods for formatted display
  String getFormattedSteps() {
    return steps.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }

  String getFormattedDistance() {
    return '${distance.toStringAsFixed(1)} km';
  }

  String getFormattedCalories() {
    return calories.toInt().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }
}

class WeeklyProgress {
  final ProgressData steps;
  final ProgressData distance;
  final ProgressData calories;

  WeeklyProgress({
    required this.steps,
    required this.distance,
    required this.calories,
  });

  factory WeeklyProgress.fromJson(Map<String, dynamic> json) {
    return WeeklyProgress(
      steps: ProgressData.fromJson(json['steps'] ?? {}),
      distance: ProgressData.fromJson(json['distance'] ?? {}),
      calories: ProgressData.fromJson(json['calories'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'steps': steps.toJson(),
      'distance': distance.toJson(),
      'calories': calories.toJson(),
    };
  }
}

class ProgressData {
  final int value;
  final int percentage;
  final String type;

  ProgressData({
    required this.value,
    required this.percentage,
    required this.type,
  });

  factory ProgressData.fromJson(Map<String, dynamic> json) {
    return ProgressData(
      value: json['value'] ?? 0,
      percentage: json['percentage'] ?? 0,
      type: json['type'] ?? 'neutral',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'value': value,
      'percentage': percentage,
      'type': type,
    };
  }

  // Helper method to get formatted percentage
  String getFormattedPercentage() {
    String sign = '';
    if (type == 'up' && percentage > 0) {
      sign = '+';
    } else if (type == 'down' && percentage > 0) {
      sign = '-';
    }
    return '$sign$percentage%';
  }

  // Helper method to check if progress is positive
  bool get isPositive {
    return type == 'up' && percentage > 0;
  }

  // Helper method to check if progress is negative
  bool get isNegative {
    return type == 'down' && percentage > 0;
  }
}

class Period {
  final String start;
  final String end;
  final String prevStart;
  final String prevEnd;

  Period({
    required this.start,
    required this.end,
    required this.prevStart,
    required this.prevEnd,
  });

  factory Period.fromJson(Map<String, dynamic> json) {
    return Period(
      start: json['start'] ?? '',
      end: json['end'] ?? '',
      prevStart: json['prevStart'] ?? '',
      prevEnd: json['prevEnd'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'start': start,
      'end': end,
      'prevStart': prevStart,
      'prevEnd': prevEnd,
    };
  }
}

class Counts {
  final int weeklyHealthEntries;
  final int totalUsersCount;
  final int usersWithHealthThisWeek;

  Counts({
    required this.weeklyHealthEntries,
    required this.totalUsersCount,
    required this.usersWithHealthThisWeek,
  });

  factory Counts.fromJson(Map<String, dynamic> json) {
    return Counts(
      weeklyHealthEntries: json['weeklyHealthEntries'] ?? 0,
      totalUsersCount: json['totalUsersCount'] ?? 0,
      usersWithHealthThisWeek: json['usersWithHealthThisWeek'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'weeklyHealthEntries': weeklyHealthEntries,
      'totalUsersCount': totalUsersCount,
      'usersWithHealthThisWeek': usersWithHealthThisWeek,
    };
  }
}