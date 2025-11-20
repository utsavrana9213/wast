import 'package:centavizers/helpers/storage_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../helpers/string_helper.dart';
import '../../network_manager/local_storage_cubit.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';
import 'delete_account_state.dart';

class DeleteAccountCubit extends Cubit<DeleteAccountState> {
  DeleteAccountCubit() : super(DeleteAccountInitial());

  deleteAccount (BuildContext context) async {
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      emit(DeleteAccountLoading());
      RestClient.deleteAccount().then((value){
        emit(DeleteAccountLoaded());
        context.read<StorageCubit>().clearStorage();
        StorageHelper().clear();
        toastMessage(value.message??"");
      }).onError((error, stackTrace){
        emit(DeleteAccountError());
      });
    }
  }
}
