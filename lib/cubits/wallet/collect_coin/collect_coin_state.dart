import 'package:centavizers/models/wallet_model/collect_coins_model.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class CollectCoinState {}

final class CollectCoinInitial extends CollectCoinState {}

final class CollectCoinLoading extends CollectCoinState {}

final class CollectCoinLoaded extends CollectCoinState {
  final CollectCoinsModel collectCoinsModel;
  CollectCoinLoaded(this.collectCoinsModel);
}

final class CollectCoinError extends CollectCoinState {}
