import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/string_helper.dart';
import '../../../network_manager/rest_client.dart';
import '../../../utils/connectivity.dart';
import '../../../utils/toast_message.dart';
import 'graph_state.dart';

class GraphCubit extends Cubit<GraphState> {
  GraphCubit() : super(GraphInitial());
  // List<GraphData> formattedData = [];
  Future<void> getWeekGraph({String? typeMode}) async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
      emit(GraphLoading());
    try {
      RestClient.getGraphApi(params: typeMode).then((value){
        // formattedData.clear();
        if (value.success == true) {
          // formattedData.addAll(value.data ?? []);
          emit(GraphLoaded(value));
        }
        else {
          toastMessage(AppString.somethingWentWrong);
          emit(GraphError());
        }
      });


    } catch (error) {
      emit(GraphError());
    }
  }
}