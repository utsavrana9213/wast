import 'package:centavizers/utils/globle_export_file.dart';
import '../../models/wallet_model/buy_store_offer_model.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';
part 'buy_store_offers_state.dart';

class BuyStoreOffersCubit extends Cubit<BuyStoreOffersState> {
  BuyStoreOffersCubit() : super(BuyStoreOffersInitial());

  buyStoreOffer(BuildContext context, sId, brandName) async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }

    // if (isClosed) return;
    emit(BuyStoreOffersLoading());

    try {
      final response = await RestClient.buyStoreOffer(sId, brandName);

      // if (isClosed) return;
      if (response.success == true) {
        emit(BuyStoreOffersLoaded(response));
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.pushNamed(context, RouteName.voucher, arguments: {
            "title": response.data?.name ?? "",
            "product": response.data?.discountOnProduct ?? "",
            "percentage": response.data?.discountPercentage ?? 0,
            "amount": response.data?.discountAmount ?? '',
            "link": response.data?.voucherLink ?? "",
            "status": response.data?.status ?? '',
            "issuedAt": response.data?.expiryDate
          });
        });
      } else {
        toastMessage(AppString.somethingWentWrong);
        if (!isClosed) emit(BuyStoreOffersError());
      }
    } catch (error) {
      if (!isClosed) emit(BuyStoreOffersError());
    }
  }
}
