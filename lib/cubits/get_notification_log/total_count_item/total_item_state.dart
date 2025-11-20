part of 'total_item_cubit.dart';

@immutable
sealed class TotalNotifyCountState {}

final class TotalNotifyCountInitial extends TotalNotifyCountState {}

final class TotalNotifyCountLoading extends TotalNotifyCountState {}

final class TotalNotifyCountLoaded extends TotalNotifyCountState {
  final NotificationCountModel TotalNotifyCountModel;
  TotalNotifyCountLoaded(this.TotalNotifyCountModel);
}

final class TotalNotifyCountError extends TotalNotifyCountState {}
