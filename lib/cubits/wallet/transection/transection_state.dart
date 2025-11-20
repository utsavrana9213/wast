part of 'transection_cubit.dart';

@immutable
sealed class TransectionState {}

final class TransectionInitial extends TransectionState {}

final class TransectionNetworkError extends TransectionState {}

final class TransectionLoading extends TransectionState {}

final class TransectionLoaded extends TransectionState {
  final TransactionsModel transectionModel;
  TransectionLoaded(this.transectionModel);
}

final class TransectionError extends TransectionState {}
