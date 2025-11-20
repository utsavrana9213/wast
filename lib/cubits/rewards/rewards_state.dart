import 'package:centavizers/models/reward_model.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class RewardsState {}

final class RewardsInitial extends RewardsState {}

final class RewardsLoading extends RewardsState {}

final class RewardsLoaded extends RewardsState {
  final RewardModel rewardModel;
  RewardsLoaded(this.rewardModel);
}

final class RewardsError extends RewardsState {}
