import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/storage_helper.dart';
import '../../../helpers/string_helper.dart';
import '../../../models/wallet_model/get_balance_model.dart';
import '../../../network_manager/rest_client.dart';
import '../../../utils/connectivity.dart';
import '../../../utils/toast_message.dart';
part 'wallet_balance_state.dart';


class WalletBalanceCubit extends Cubit<WalletBalanceState> {
  WalletBalanceCubit() : super(WalletBalanceInitial());

  Future<void> getWalletBalanceData() async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
    emit(WalletBalanceLoading());

    try {
      final value = await RestClient.walletBalance();
      if (value.success == true) {
        var balance = value.data?.balance.toString() ?? "0";
        StorageHelper().setWalletBalance(balance);
        emit(WalletBalanceLoaded(value));
      }

      else {emit(WalletBalanceError());}

    } catch (error) {
      emit(WalletBalanceError());
    }
  }


}
