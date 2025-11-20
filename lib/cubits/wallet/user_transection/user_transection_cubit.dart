import 'package:centavizers/cubits/wallet/user_transection/user_transection_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/string_helper.dart';
import '../../../network_manager/rest_client.dart';
import '../../../utils/connectivity.dart';
import '../../../utils/toast_message.dart';

class UserTransectionCubit extends Cubit<UserTransectionState> {
  UserTransectionCubit() : super(UserTransectionInitial());

  Future<void> refreshUserTransactions() async {
    await getUserTransectionData();
  }


  Future<void> getUserTransectionData() async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
      emit(UserTransectionLoading());

    try {
       final response = await RestClient.userTransection();
       if(response.success == true){
         emit(UserTransectionLoaded(response));
       }else{
         emit(UserTransectionError());
       }
    } catch (error) {
      emit(UserTransectionError());
    }
  }


}
