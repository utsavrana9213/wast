import 'package:centavizers/models/log_notification_model/notification_count_model.dart';
import 'package:centavizers/network_manager/rest_client.dart';
import 'package:centavizers/utils/globle_export_file.dart';
part 'total_item_state.dart';

class TotalNotifyCountCubit extends Cubit<TotalNotifyCountState> {
  TotalNotifyCountCubit() : super(TotalNotifyCountInitial());


  totalNotifyCount () {
    emit(TotalNotifyCountLoading());

    RestClient.getNotificationCount().then((value){
      emit(TotalNotifyCountLoaded(value));

    }).onError((error, stackTrace){
      emit(TotalNotifyCountError());
    });
  }
}
