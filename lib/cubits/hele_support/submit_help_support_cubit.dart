
import 'package:centavizers/helpers/string_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';

part 'submit_help_support_state.dart';

class SubmitHelpSupportCubit extends Cubit<SubmitHelpSupportState> {
  SubmitHelpSupportCubit() : super(SubmitHelpSupportInitial());


  createSupport({context, imageFile, type,title,description}) async {
    
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      emit(SubmitHelpSupportLoading());


      // String phone = mobileNumber.replaceAll('-', '');
      Map<String, String> params = {
        "type": type,
        "title": title,
        "description": description,
      };

print("paramsparams======>${params}");

      RestClient.submitHelpSupportApi(file: imageFile, pragma: params,imgKeyName: "attachment").then((value){
        emit(SubmitHelpSupportLoaded());
        toastMessage(value.message??"");
      }).onError((error, stackTrace){
        emit(SubmitHelpSupportError());
      });
    }
  }

}

// Navigator.pushNamedAndRemoveUntil(context, RouteName.bottomBarTabs, (route) => false);


