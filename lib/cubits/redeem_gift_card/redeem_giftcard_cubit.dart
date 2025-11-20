import 'package:centavizers/cubits/redeem_gift_card/redeem_gift_card_state.dart';
import 'package:centavizers/network_manager/rest_client.dart';
import 'package:centavizers/utils/globle_export_file.dart';

class RedeemGiftCardCubit extends Cubit<RedeemGiftCardState>{
  RedeemGiftCardCubit(): super(RedeemGiftCardInitialState());

  redeemAGiftCard(String giftCardId, String brandCode) async {
    emit(RedeemGiftCardInitialState());

    try{
      var response = await RestClient.redeemGiftCard(giftCardId, brandCode);
      emit(RedeemGiftCardSuccessState(model: response));
    }catch(e){
      emit(RedeemGiftCardErrorState(message: e.toString()));
    }
  }


}