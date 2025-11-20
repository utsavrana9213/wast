import 'package:centavizers/models/gift_card/redeem_gift_card.dart';

abstract class RedeemGiftCardState{}

class RedeemGiftCardInitialState extends RedeemGiftCardState{}

class RedeemGiftCardSuccessState extends RedeemGiftCardState{
  RedeemGiftCardModel? model;
  RedeemGiftCardSuccessState({required this.model});
}

class RedeemGiftCardErrorState extends RedeemGiftCardState{
  String? message;
  RedeemGiftCardErrorState({this.message});
}