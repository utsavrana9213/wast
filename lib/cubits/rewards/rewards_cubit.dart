import 'package:centavizers/cubits/rewards/rewards_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../helpers/string_helper.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';

class RewardsCubit extends Cubit<RewardsState> {
  RewardsCubit() : super(RewardsInitial());

  Future<void> getRewardsData({String? type}) async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
    emit(RewardsLoading());

    try {
      RestClient.getReward(type: type).then((value){
        if (value.success == true) {
          emit(RewardsLoaded(value));
        }
        else {
          toastMessage(AppString.somethingWentWrong);
          emit(RewardsError());
        }
      });
    } catch (error) {
      emit(RewardsError());
      debugPrint("Error during RewardsData:======> $error");
    }
  }


}
