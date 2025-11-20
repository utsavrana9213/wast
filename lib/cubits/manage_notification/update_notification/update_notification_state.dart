import 'package:flutter/foundation.dart';



@immutable
sealed class UpdateNotificationState {}

final class UpdateNotificationInitial extends UpdateNotificationState {}

final class UpdateNotificationLoading extends UpdateNotificationState {}

final class UpdateNotificationLoaded extends UpdateNotificationState {
  final dynamic updateNotificationsModel;
  UpdateNotificationLoaded(this.updateNotificationsModel);
}

final class UpdateNotificationError extends UpdateNotificationState {
  final String errorMessage;
  UpdateNotificationError({required this.errorMessage});
}

// @immutable
// sealed class UpdateNotificationState {}
//
// final class UpdateNotificationInitial extends UpdateNotificationState {}
//
// final class UpdateNotificationLoading extends UpdateNotificationState {}
//
// final class UpdateNotificationLoaded extends UpdateNotificationState {
//   final dynamic updateNotificationsModel;
//   UpdateNotificationLoaded(this.updateNotificationsModel);
// }
//
// final class UpdateNotificationError extends UpdateNotificationState {}
//
//

