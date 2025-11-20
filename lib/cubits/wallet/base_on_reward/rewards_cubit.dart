import 'package:centavizers/cubits/wallet/base_on_reward/rewards_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/string_helper.dart';
import '../../../network_manager/rest_client.dart';
import '../../../utils/connectivity.dart';
import '../../../utils/toast_message.dart';

class WalletRewardsCubit extends Cubit<WalletRewardsState> {
  WalletRewardsCubit() : super(WalletRewardsInitial());

  Future<void> getWalletRewardsData() async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
    emit(WalletRewardsLoading());

    try {
      final value = await RestClient.getWalletReward();
        if (value.success == true) {
          emit(WalletRewardsLoaded(value));
        }
        else {
          toastMessage(AppString.somethingWentWrong);
          emit(WalletRewardsError());
        }
    } catch (error) {
      emit(WalletRewardsError());
    }
  }
}
