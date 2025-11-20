import 'package:centavizers/cubits/wallet/collect_login_coin/collect_login_coin_state.dart';
import 'package:centavizers/helpers/string_helper.dart';
import 'package:centavizers/network_manager/rest_client.dart';
import 'package:centavizers/utils/connectivity.dart';
import 'package:centavizers/utils/toast_message.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CollectLoginCoinCubit extends Cubit<CollectLoginCoinState> {
  CollectLoginCoinCubit() : super(CollectLoginCoinInitial());

 getCollectLoginCoinData({required String? sId}) async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
     emit(CollectLoginCoinLoading());
    try {
      final response = await  RestClient.collectLoginCoinsApi(rewardId: sId);
      if (response.success == true) {
        emit(CollectLoginCoinLoaded(response));
      } else {
        emit(CollectLoginCoinError());
      }

      toastMessage(response.message.toString());

    } catch (error) {
      emit(CollectLoginCoinError());
    }
  }
}
