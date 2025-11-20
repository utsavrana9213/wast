import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/string_helper.dart';
import '../../../network_manager/rest_client.dart';
import '../../../utils/connectivity.dart';
import '../../../utils/toast_message.dart';
import 'bar_chart_state.dart';

class BarChartCubit extends Cubit<BarChartState> {
  BarChartCubit() : super(BarChartInitial());
  // List<BarCharData> chartData = [];
  Future<void> getBarChart({String? startDate, String? endDate}) async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
      emit(BarChartLoading());

    try {
      RestClient.getBarChartsApi(startDate: startDate, endDate: endDate).then((value){
        // chartData.clear();
        if (value.success == true) {
          // chartData.addAll(value.data ?? []);
          emit(BarChartLoaded(value));
        }
        else {
          toastMessage(AppString.somethingWentWrong);
          emit(BarChartError());
        }
      });


    } catch (error) {
      emit(BarChartError());
    }
  }
}