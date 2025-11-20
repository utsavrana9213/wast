import 'package:centavizers/models/distributed_reward_model.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class DistributedRewardsState {}

final class DistributedRewardsInitial extends DistributedRewardsState {}

final class DistributedRewardsLoading extends DistributedRewardsState {}

final class DistributedRewardsLoaded extends DistributedRewardsState {
  final DistributedBadgeModel distributedRewardModel;
  DistributedRewardsLoaded(this.distributedRewardModel);
}

final class DistributedRewardsError extends DistributedRewardsState {}
