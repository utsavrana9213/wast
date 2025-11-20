import 'package:centavizers/models/challenges/joined_challenege_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class JoinChallengesState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class JoinChallengesInitial extends JoinChallengesState {}

final class JoinChallengesLoading extends JoinChallengesState {}

final class JoinChallengesLoaded extends JoinChallengesState {
  final JoinChallengeModel joinChallengeModel;
  JoinChallengesLoaded(this.joinChallengeModel);

  @override
  List<Object?> get props => [joinChallengeModel];
}

final class JoinChallengesError extends JoinChallengesState {}