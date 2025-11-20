import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/string_helper.dart';
import '../../../network_manager/rest_client.dart';
import '../../../utils/connectivity.dart';
import '../../../utils/toast_message.dart';
import 'collect_coin_state.dart';

class CollectCoinCubit extends Cubit<CollectCoinState> {
  CollectCoinCubit() : super(CollectCoinInitial());

  Future<void> getCollectCoinData({String? id}) async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
     emit(CollectCoinLoading());
    try {
      final response = await  RestClient.collectCoinsApi(sId: id);
      if (response.success == true) {
        emit(CollectCoinLoaded(response));
      } else {
        emit(CollectCoinError());
      }

      toastMessage(response.message.toString());

    } catch (error) {
      emit(CollectCoinError());
    }
  }
}
