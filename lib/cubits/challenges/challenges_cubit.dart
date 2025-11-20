import 'package:centavizers/cubits/challenges/challenges_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../helpers/string_helper.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';

class ChallengesCubit extends Cubit<ChallengesState> {
  ChallengesCubit() : super(ChallengesInitial());

  Future<void> getChallengesData() async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      emit(ChallengesError());
      return;
    }
    emit(ChallengesLoading());

    try {
      final value = await RestClient.getChallenge();
      if (value.success == true) {
        emit(ChallengesLoaded(value));
      } else {
        toastMessage(AppString.somethingWentWrong);
        emit(ChallengesError());
      }
    } catch (error) {
      emit(ChallengesError());
      debugPrint("Error during ChallengesData:======> $error");
    }
  }


}
