import 'package:centavizers/models/wallet_model/user_trasection_history.dart';
import 'package:flutter/cupertino.dart';

@immutable
sealed class UserTransectionState {}

final class UserTransectionInitial extends UserTransectionState {}

final class UserTransectionNetworkError extends UserTransectionState {}

final class UserTransectionLoading extends UserTransectionState {}

final class UserTransectionLoaded extends UserTransectionState {
  final UserTransectionModel userTransectionModel;
  UserTransectionLoaded(this.userTransectionModel);
}

final class UserTransectionError extends UserTransectionState {}
