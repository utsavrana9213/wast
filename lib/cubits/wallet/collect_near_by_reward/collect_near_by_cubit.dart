import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/string_helper.dart';
import '../../../network_manager/rest_client.dart';
import '../../../utils/connectivity.dart';
import '../../../utils/toast_message.dart';
import 'collect_near_by_state.dart';

class CollectNearByCubit extends Cubit<CollectNearByState> {
  CollectNearByCubit() : super(CollectNearByInitial());

  Future<void> getCollectNearByData({String? id}) async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
     emit(CollectNearByLoading());
    try {
      final response = await  RestClient.collectNearBysApi(rewardId: id??"");

      if (response.success == true) {

        emit(CollectNearByLoaded(response));

      } else {
        emit(CollectNearByError());
      }

      toastMessage(response.message.toString());

    } catch (error) {
      emit(CollectNearByError());
    }
  }
}



// coin card id  == true

// coin claim status == true

// coin