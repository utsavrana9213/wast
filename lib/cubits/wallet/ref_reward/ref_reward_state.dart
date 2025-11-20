import 'package:centavizers/models/wallet_model/ref_reward_model.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class RefRewardState {}

final class RefRewardInitial extends RefRewardState {}

final class RefRewardLoading extends RefRewardState {}

final class RefRewardLoaded extends RefRewardState {
  final RefRewardModel refRewardsModel;
  RefRewardLoaded(this.refRewardsModel);
}

final class RefRewardError extends RefRewardState {}
