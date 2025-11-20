import 'package:centavizers/cubits/static_content/static_content_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../helpers/string_helper.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';

class StaticContentCubit extends Cubit<StaticContentState> {
  StaticContentCubit() : super(StaticContentInitial());


  Future<void> getStaticContentData({contentText}) async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
    emit(StaticContentLoading());
    try {
      RestClient.staticContentApi(contentText: contentText).then((value){
        if (value.success == true) {
          emit(StaticContentLoaded(value));
        }
        else {
          toastMessage(AppString.somethingWentWrong);
          emit(StaticContentError());
        }
      });
    } catch (error) {
      emit(StaticContentError());
      debugPrint("Error during staticContentData:======> $error");
    }
  }


}
