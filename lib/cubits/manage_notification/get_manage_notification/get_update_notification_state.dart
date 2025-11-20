import 'package:flutter/foundation.dart';

@immutable
abstract class GetNotificationState {}
class GetNotificationInitial extends GetNotificationState {}
class GetNotificationLoading extends GetNotificationState {
  // bool? isUpdate = false;
  // GetNotificationLoaded(this.isUpdate);
}
class GetNotificationLoaded extends GetNotificationState {
  final Map<String, dynamic> data;

  GetNotificationLoaded(this.data);
}
class GetNotificationError extends GetNotificationState {
  final String message;
  GetNotificationError(this.message);
}

// Update Notification States
abstract class UpdateNotificationState {}
class UpdateNotificationInitial extends UpdateNotificationState {}
class UpdateNotificationLoading extends UpdateNotificationState {}
class UpdateNotificationLoaded extends UpdateNotificationState {
  final Map<String, bool> data;
  UpdateNotificationLoaded(this.data);
}
class UpdateNotificationError extends UpdateNotificationState {
  final String message;
  UpdateNotificationError(this.message);
}
// sealed class GetNotificationState {}
//
// final class GetNotificationInitial extends GetNotificationState {}
//
// final class GetNotificationLoading extends GetNotificationState {}
//
// final class GetNotificationLoaded extends GetNotificationState {
//   final dynamic getNotificationsModel;
//   GetNotificationLoaded(this.getNotificationsModel);
// }
//
// final class GetNotificationError extends GetNotificationState {}
//


