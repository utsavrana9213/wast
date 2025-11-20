import 'package:flutter/foundation.dart';

@immutable
sealed class JoinNewChallengesState {}

final class JoinNewChallengesInitial extends JoinNewChallengesState {}

final class JoinNewChallengesLoading extends JoinNewChallengesState {}

final class JoinNewChallengesLoaded extends JoinNewChallengesState {
  final dynamic joinNewChallengeModel;
  JoinNewChallengesLoaded(this.joinNewChallengeModel);
}

final class JoinNewChallengesError extends JoinNewChallengesState {}

