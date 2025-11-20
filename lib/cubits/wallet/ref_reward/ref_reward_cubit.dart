import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/string_helper.dart';
import '../../../network_manager/rest_client.dart';
import '../../../utils/connectivity.dart';
import '../../../utils/toast_message.dart';
import 'ref_reward_state.dart';

class RefRewardCubit extends Cubit<RefRewardState> {
  RefRewardCubit() : super(RefRewardInitial());
  var rewardCoin = '0';
  Future<void> getRefRewardData() async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
     emit(RefRewardLoading());
    try {
      final response = await  RestClient.getRefReward();
      if(response.success == true){
        rewardCoin = response.response?.coins.toString()??'';
        emit(RefRewardLoaded(response));
      }else{
        emit(RefRewardError());
        toastMessage(response.message.toString());
      }
    } catch (error) {
      emit(RefRewardError());
    }
  }
}
