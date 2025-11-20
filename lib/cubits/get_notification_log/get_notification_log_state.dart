import 'package:centavizers/models/log_notification_model/notification_log.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class GetNotificationLogState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class GetNotificationLogInitial extends GetNotificationLogState {}

final class GetNotificationLogLoading extends GetNotificationLogState {}

final class GetNotificationLogLoaded extends GetNotificationLogState {
  final NotificationLogModel getNotificationLogsModel;

  GetNotificationLogLoaded(this.getNotificationLogsModel);

  @override
  List<Object?> get props => [getNotificationLogsModel];
}

final class GetNotificationLogError extends GetNotificationLogState {}




