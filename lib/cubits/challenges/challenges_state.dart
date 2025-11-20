import 'package:centavizers/models/challenges/get_challenges_model.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:equatable/equatable.dart';

@immutable
sealed class ChallengesState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class ChallengesInitial extends ChallengesState {}

final class ChallengesLoading extends ChallengesState {}

final class ChallengesLoaded extends ChallengesState {
  final GetChallengeModel challengeModel;
  ChallengesLoaded(this.challengeModel);

  @override
  List<Object?> get props => [challengeModel];
}

final class ChallengesError extends ChallengesState {}




