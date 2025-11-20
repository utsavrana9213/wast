import 'package:flutter_bloc/flutter_bloc.dart';
import '../../helpers/string_helper.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';
import 'join_new_challenges_state.dart';

class JoinNewChallengesCubit extends Cubit<JoinNewChallengesState> {
  JoinNewChallengesCubit() : super(JoinNewChallengesInitial());

  getJoinNewChallengesData({String? id}) async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }

    emit(JoinNewChallengesLoading());

    try {
      final value = await RestClient.joinNewChallenge(sId: id);
      if (value['success'] == true) {
        emit(JoinNewChallengesLoaded(value));
      }
      else {
        emit(JoinNewChallengesError());
      }
      toastMessage(value['message']??"");
    } catch (error) {
      emit(JoinNewChallengesError());
    }
  }



}
