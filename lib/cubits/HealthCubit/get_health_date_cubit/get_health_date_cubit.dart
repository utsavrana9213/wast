import 'package:centavizers/helpers/storage_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/string_helper.dart';
import '../../../network_manager/rest_client.dart';
import '../../../utils/connectivity.dart';
import '../../../utils/toast_message.dart';
import 'get_health_date_state.dart';

class GetHealthDateCubit extends Cubit<GetHealthDateState> {
  GetHealthDateCubit() : super(GetHealthDateInitial());
  var stepItem = '';
  Future<void> getHealthDate({String? date, bool? showLoader = false}) async {
    DateTime now = DateTime.now();
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
    if(showLoader == true) {
      emit(GetHealthDateLoading());
    }
    try {
      RestClient.getHealthSyncApi(
          sourceName: StorageHelper().getDeviceType() == "iOS" ? "apple_healthkit" : "google_health_connect",
          date: now.toString()
      ).then((value){
        if (value.success == true) {
          emit(GetHealthDateLoaded(value));
        }
        else {
          toastMessage(AppString.somethingWentWrong);
          emit(GetHealthDateError());
        }
      });


    } catch (error) {
      emit(GetHealthDateError());
      debugPrint("Error during GetHealthDate: $error");
    }
  }
}