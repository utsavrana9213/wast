import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/string_helper.dart';
import '../../../models/wallet_model/transection_model.dart';
import '../../../network_manager/rest_client.dart';
import '../../../utils/connectivity.dart';
import '../../../utils/toast_message.dart';
part 'transection_state.dart';


class TransectionCubit extends Cubit<TransectionState> {
  TransectionCubit() : super(TransectionInitial());
  
  int _currentPage = 1;
  static const int _pageSize = 20;

  Future<void> getTransectionData({int page = 1}) async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }
    emit(TransectionLoading());

    try {
      final value = await RestClient.transection(page: page, limit: _pageSize);
      final itemsCount = value.data?.items?.length ?? 0;
      // Debug logs
      // ignore: avoid_print
      print('🧾 Transactions API Response:');
      // ignore: avoid_print
      print('  Success: ${value.success}');
      // ignore: avoid_print
      print('  Status: ${value.status}');
      // ignore: avoid_print
      print('  Message: ${value.message}');
      // ignore: avoid_print
      print('  Items count: $itemsCount');

      if (value.success == true || itemsCount >= 0) {
        _currentPage = page;
        emit(TransectionLoaded(value));
      }

      else {emit(TransectionError());}

    } catch (error) {
      // ignore: avoid_print
      print('❌ Transactions API Exception: $error');
      emit(TransectionError());
    }
  }
  
  Future<void> nextPage() async {
    final currentState = state;
    if (currentState is TransectionLoaded) {
      final hasNext = currentState.transectionModel.data?.hasNextPage ?? false;
      if (hasNext) {
        await getTransectionData(page: _currentPage + 1);
      }
    }
  }
  
  Future<void> previousPage() async {
    final currentState = state;
    if (currentState is TransectionLoaded) {
      final hasPrev = currentState.transectionModel.data?.hasPrevPage ?? false;
      if (hasPrev && _currentPage > 1) {
        await getTransectionData(page: _currentPage - 1);
      }
    }
  }
  
  Future<void> refreshTransactions() async {
    await getTransectionData(page: 1);
  }


}
