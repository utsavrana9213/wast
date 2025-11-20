// import 'dart:convert';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../helpers/string_helper.dart';
// import '../../../main_common.dart';
// import '../../../network_manager/rest_client.dart';
// import '../../../utils/connectivity.dart';
// import '../../../utils/toast_message.dart';
// import '../distributed_rewards_cubit.dart';
// import 'redeem_status_state.dart';
//
//
// class RedeemStatusCubit extends Cubit<RedeemStatusState> {
//   RedeemStatusCubit() : super(RedeemStatusInitial());
//
//    getRedeemStatusData({String? giftLink}) async {
//     if (!await isNetworkAvailable()) {
//       toastMessage(AppString.connectYourInternet);
//       return;
//     }
//
//     emit(RedeemStatusLoading());
//
//     try {
//       var params = {"giftLink": giftLink ?? ""};
//       String jsonParams = json.encode(params);
//
//       final response = await RestClient.checkRedeemStatus(reqBody: jsonParams);
//
//       if (response.success == true) {
//         emit(RedeemStatusLoaded(response));
//       } else {
//         emit(RedeemStatusError());
//       }
//
//       navigatorContext?.read<RewardsCubit>().getRewardsData(type: "discount");
//
//
//       toastMessage(response.message.toString());
//     } catch (error) {
//       emit(RedeemStatusError());
//     }
//   }
// }
