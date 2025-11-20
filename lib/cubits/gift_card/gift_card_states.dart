import 'package:centavizers/models/gift_card/gift_card_model.dart';
import 'package:centavizers/models/gift_card/voucher_code_model.dart';

import '../../models/gift_card/redeem_gift_card.dart';

abstract class GiftCardState{}

class GiftCardLoadingState extends GiftCardState{}

class GiftCardSuccessState extends GiftCardState{
  GiftCardModel? giftCardModel;

  GiftCardSuccessState({required this.giftCardModel});
}


class RedeemGiftCardSuccessState extends GiftCardState{
  RedeemGiftCardModel? model;
  RedeemGiftCardSuccessState({required this.model});
}

class GiftCardErrorState extends GiftCardState{
  String? errorMessage;

  GiftCardErrorState({required this.errorMessage});
}

class GetVoucherCodeState extends GiftCardState{
  final VoucherModel? model;

  GetVoucherCodeState({required this.model});
}