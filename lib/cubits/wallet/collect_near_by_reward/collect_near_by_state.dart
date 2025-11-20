import 'package:centavizers/models/wallet_model/nearby_coin_claim_model.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class CollectNearByState {}

final class CollectNearByInitial extends CollectNearByState {}

final class CollectNearByLoading extends CollectNearByState {}

final class CollectNearByLoaded extends CollectNearByState {
  final WallerRewardClaimModel collectNearBysModel;
  CollectNearByLoaded(this.collectNearBysModel);
}

final class CollectNearByError extends CollectNearByState {}
