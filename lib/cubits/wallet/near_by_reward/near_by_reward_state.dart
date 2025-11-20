import 'package:centavizers/models/wallet_model/near_by_reward.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class NearByRewardState {}

final class NearByRewardInitial extends NearByRewardState {}

final class NearByRewardLoading extends NearByRewardState {}

final class NearByRewardLoaded extends NearByRewardState {
  final NearByReward nearByRewardsModel;
  NearByRewardLoaded(this.nearByRewardsModel);
}

final class NearByRewardError extends NearByRewardState {}
