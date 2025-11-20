import 'package:centavizers/utils/globle_export_file.dart';
import '../../models/wallet_model/store_listing_model.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';

part 'store_state.dart';

class StoreCubit extends Cubit<StoreState> {
  StoreCubit() : super(StoreInitial());
  getStoreListing() async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
    emit(StoreLoading());
    try {
      RestClient.getStoreListingApi().then((response) {
        if (response.success == true) {
          emit(StoreLoaded(response));
        }
        else {
          toastMessage(AppString.somethingWentWrong);
          emit(StoreError());
        }
      });
    }
    catch (error) {
      emit(StoreError());
    }
  }
}
