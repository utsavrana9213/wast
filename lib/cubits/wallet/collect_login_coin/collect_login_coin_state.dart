import 'package:centavizers/models/wallet_model/collect_login_coin.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class CollectLoginCoinState {}

final class CollectLoginCoinInitial extends CollectLoginCoinState {}

final class CollectLoginCoinLoading extends CollectLoginCoinState {}

final class CollectLoginCoinLoaded extends CollectLoginCoinState {
  final CollectLoginCoinsModel collectLoginCoinsModel;
  CollectLoginCoinLoaded(this.collectLoginCoinsModel);
}

final class CollectLoginCoinError extends CollectLoginCoinState {}



