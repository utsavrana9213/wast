import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../helpers/string_helper.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';
import 'distributed_rewards_state.dart';

class DistributedRewardsCubit extends Cubit<DistributedRewardsState> {
  DistributedRewardsCubit() : super(DistributedRewardsInitial());

  Future<void> getDistributedRewardsData({String? type,page}) async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
    emit(DistributedRewardsLoading());

    try {
      RestClient.getAllNearBysApi(type: type, page: page ?? '1',limit:'10').then((value){
        if (value.success == true) {
          emit(DistributedRewardsLoaded(value));
        }
        else {
          toastMessage(AppString.somethingWentWrong);
          emit(DistributedRewardsError());
        }
      });
    } catch (error) {
      emit(DistributedRewardsError());
      debugPrint("Error during DistributedRewardsData:======> $error");
    }
  }


}
