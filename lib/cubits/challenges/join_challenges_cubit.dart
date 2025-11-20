import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../helpers/string_helper.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';
import 'join_challenges_state.dart';

class JoinChallengesCubit extends Cubit<JoinChallengesState> {
  JoinChallengesCubit() : super(JoinChallengesInitial());

  Future<void> getJoinChallengesData() async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
    emit(JoinChallengesLoading());

    try {
      final value = await RestClient.getJoinChallenge();
          // .then((value){
        if (value.success == true) {
          emit(JoinChallengesLoaded(value));
        }
        else {
          toastMessage(AppString.somethingWentWrong);
          emit(JoinChallengesError());
        }
      // });
    } catch (error) {
      emit(JoinChallengesError());
      debugPrint("Error during ChallengesData:======> $error");
    }
  }


}
