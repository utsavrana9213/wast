import 'package:flutter/foundation.dart';
import '../../models/challenges/challenge_details.dart';

@immutable
sealed class ChallengesDetailsState {}

final class ChallengesDetailsInitial extends ChallengesDetailsState {}

final class ChallengesDetailsLoading extends ChallengesDetailsState {}

final class ChallengesDetailsLoaded extends ChallengesDetailsState {
  final GetChallengeDetailsModel getChallengeDetailsModel;
  ChallengesDetailsLoaded(this.getChallengeDetailsModel);
}

final class ChallengesDetailsError extends ChallengesDetailsState {}

