import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/string_helper.dart';
import '../../../network_manager/rest_client.dart';
import '../../../utils/connectivity.dart';
import '../../../utils/toast_message.dart';
import 'near_by_reward_state.dart';

class NearByRewardCubit extends Cubit<NearByRewardState> {
  NearByRewardCubit() : super(NearByRewardInitial());

  Future<void> getNearByRewardData() async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
    emit(NearByRewardLoading());
    try {
      final response = await RestClient.getNearReward();
      
      if(response.success == true){
        emit(NearByRewardLoaded(response));
      }else{
        emit(NearByRewardError());
        toastMessage(response.message.toString());
      }
    } catch (error) {
      emit(NearByRewardError());
      toastMessage(AppString.somethingWentWrong);
    }
  }
}
