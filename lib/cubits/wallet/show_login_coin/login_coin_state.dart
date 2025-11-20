import 'package:centavizers/models/wallet_model/reward_coin_model.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class LoginCoinState {}

final class LoginCoinInitial extends LoginCoinState {}

final class LoginCoinLoading extends LoginCoinState {}

final class LoginCoinLoaded extends LoginCoinState {
  final RewardCoinsModel? loginCoinsModel;
  LoginCoinLoaded(this.loginCoinsModel);
}

final class LoginCoinError extends LoginCoinState {}
