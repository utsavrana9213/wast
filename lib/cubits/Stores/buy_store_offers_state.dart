part of 'buy_store_offers_cubit.dart';

@immutable
sealed class BuyStoreOffersState {}

final class BuyStoreOffersInitial extends BuyStoreOffersState {}
final class BuyStoreOffersLoading extends BuyStoreOffersState {}
final class BuyStoreOffersLoaded extends BuyStoreOffersState {
  final BuyStoreOfferModel buyStoreOfferModel;
  BuyStoreOffersLoaded(this.buyStoreOfferModel);
}
final class BuyStoreOffersError extends BuyStoreOffersState {}
