import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../helpers/string_helper.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';
import 'challenges_details_state.dart';

class ChallengesDetailsCubit extends Cubit<ChallengesDetailsState> {
  ChallengesDetailsCubit() : super(ChallengesDetailsInitial());

  Future<void> getChallengesDetailsData({String? sId}) async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }

    emit(ChallengesDetailsLoading());

    try {
      final response = await RestClient.getChallengeDetails(sId: sId);

      if (response.success == true) {
        emit(ChallengesDetailsLoaded(response));
      } else {
        toastMessage(AppString.somethingWentWrong);
        emit(ChallengesDetailsError());
      }
    } catch (error, stackTrace) {
      debugPrint("Error in getChallengesDetailsData: $error");
      debugPrint("StackTrace: $stackTrace");
      toastMessage(AppString.somethingWentWrong);
      emit(ChallengesDetailsError());
    }
  }
}

