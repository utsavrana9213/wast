import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/string_helper.dart';
import '../../../network_manager/rest_client.dart';
import '../../../utils/connectivity.dart';
import '../../../utils/toast_message.dart';
import 'login_coin_state.dart';

class LoginCoinCubit extends Cubit<LoginCoinState> {
  LoginCoinCubit() : super(LoginCoinInitial());
 var dataCount = 0;
 getLoginCoinData() async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
     emit(LoginCoinLoading());
    try {
      final response = await  RestClient.showLoginCoinsApi();
      if (response.success == true) {
        dataCount = response.data?.length??0;
        emit(LoginCoinLoaded(response));
      } else {
        emit(LoginCoinError());
      }

      // toastMessage(response.message.toString());

    } catch (error) {
      emit(LoginCoinError());
    }
  }
}
