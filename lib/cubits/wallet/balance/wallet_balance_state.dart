part of 'wallet_balance_cubit.dart';

@immutable
sealed class WalletBalanceState {}

final class WalletBalanceInitial extends WalletBalanceState {}

final class WalletBalanceNetworkError extends WalletBalanceState {}

final class WalletBalanceLoading extends WalletBalanceState {}

final class WalletBalanceLoaded extends WalletBalanceState {
  final WalletBalanceModel walletBalanceModel;
  WalletBalanceLoaded(this.walletBalanceModel);
}

final class WalletBalanceError extends WalletBalanceState {}
