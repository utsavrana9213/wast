import 'package:centavizers/models/wallet_model/base_on_reward_model.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class WalletRewardsState {}

final class WalletRewardsInitial extends WalletRewardsState {}

final class WalletRewardsLoading extends WalletRewardsState {}

final class WalletRewardsLoaded extends WalletRewardsState {
  final BasedOnRewardTypeModel walletRewardModel;
  WalletRewardsLoaded(this.walletRewardModel);
}

final class WalletRewardsError extends WalletRewardsState {}
