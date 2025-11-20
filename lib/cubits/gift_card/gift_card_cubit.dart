import 'package:centavizers/cubits/gift_card/gift_card_states.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';

class GiftCardCubit extends Cubit<GiftCardState> {
  GiftCardCubit() : super(GiftCardLoadingState());

  getGiftCards() async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }

    emit(GiftCardLoadingState());

    try {
      RestClient.fetchGiftCards().then((response) {
        if (response.success == true) {
          emit(GiftCardSuccessState(giftCardModel: response));
        } else {
          toastMessage(AppString.somethingWentWrong);
          emit(GiftCardErrorState(errorMessage: response.message));
        }
      });
    } catch (error) {
      emit(
        GiftCardErrorState(errorMessage: error.toString()),
      );
    }
  }

  redeemAGiftCard(String giftCardId, String brandCode) async {
    emit(GiftCardLoadingState());

    try {
      var response = await RestClient.redeemGiftCard(giftCardId, brandCode);
      if (response.success == true) {
        emit(RedeemGiftCardSuccessState(model: response));
      } else {
        emit(GiftCardErrorState(errorMessage: response.message));
      }
    } catch (e) {
      emit(GiftCardErrorState(errorMessage: e.toString()));
    }
  }

  scrapVoucherCode(String voucherLink) async {
    emit(GiftCardLoadingState());

    Map<String, dynamic> data = {"voucherLink": voucherLink};

    try {
      var response = await RestClient.getVoucherCode(data);

      if (response.success == true) {
        emit(GetVoucherCodeState(model: response));
      } else {
        emit(GiftCardErrorState(errorMessage: response.message));
      }
    } catch (e) {
      emit(GiftCardErrorState(errorMessage: e.toString()));
    }
  }
}
