part of 'store_cubit.dart';

@immutable
sealed class StoreState {}

final class StoreInitial extends StoreState {}
final class StoreLoading extends StoreState {}
final class StoreLoaded extends StoreState {
  final StoreListingModel? storeListingModel;
  StoreLoaded(this.storeListingModel);
}
final class StoreError extends StoreState {}
