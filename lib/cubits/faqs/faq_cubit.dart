import 'package:centavizers/cubits/faqs/faq_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';

class FAQCubit extends Cubit<FAQState> {
  FAQCubit() : super(FAQInitial());

  getFAQs () async {
    if(!await isNetworkAvailable()){
      emit(FAQNetworkError());
    }else{
      emit(FAQLoading());

      RestClient.faqApi().then((value){
        emit(FAQLoaded(value));
      }).onError((error, stackTrace){
        emit(FAQError());
      });

    }
  }

}
