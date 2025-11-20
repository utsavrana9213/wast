import 'package:centavizers/cubits/get_notification_log/total_count_item/total_item_cubit.dart';
import 'package:centavizers/models/log_notification_model/notification_log.dart';
import 'package:centavizers/network_manager/rest_client.dart';
import 'package:centavizers/utils/globle_export_file.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
import 'get_notification_log_state.dart';


class GetNotificationLogCubit extends Cubit<GetNotificationLogState> {
  GetNotificationLogCubit() : super(GetNotificationLogInitial());

  int currentPage = 1;
  final int perPageLimit = 10;
  bool isFetching = false;
  bool hasMoreData = true;
  bool isButton = false;

  List<Notifications> allNotifications = [];

  Future<void> getGetNotificationLogData({bool isRefresh = false}) async {
    if (isFetching || (!hasMoreData && !isRefresh)) return;

    if (isRefresh) {
      currentPage = 1;
      allNotifications.clear();
      hasMoreData = true;
      emit(GetNotificationLogLoading());
    }

    isFetching = true;

    try {
      final response = await RestClient.getNotificationLog(
        page: currentPage.toString(),
        limit: perPageLimit.toString(),
      );

      if (response.success == true) {
        final newNotifications = response.data?.notifications ?? [];

        if (newNotifications.length < perPageLimit) {
          hasMoreData = false;
        }

        allNotifications.addAll(newNotifications);

        emit(GetNotificationLogLoaded(
          NotificationLogModel(
            success: true,
            data: Data(
              notifications: allNotifications,
              currentPage: currentPage,
              totalPages: response.data?.totalPages,
            ),
          ),
        ));
        isButton = true;
        // context.read<TotalNotifyCountCubit>().totalNotifyCount();
        currentPage++;
      } else {
        emit(GetNotificationLogError());
        isButton = false;
      }
    } catch (e) {
      emit(GetNotificationLogError());
    } finally {
      isFetching = false;
      isButton = false;
    }
  }
}

// class GetNotificationLogCubit extends Cubit<GetNotificationLogState> {
//   GetNotificationLogCubit() : super(GetNotificationLogInitial());
// String? pageNo = "1";
// String? perLimit = "10";
// Future<void> getGetNotificationLogData() async {
//       emit(GetNotificationLogLoading());
//     try {
//       final response = await RestClient.getNotificationLog(page: pageNo, limit: perLimit);
//       if (response.success == true) {
//         emit(GetNotificationLogLoaded(response));
//       } else {
//         emit(GetNotificationLogError());
//       }
//     } catch (e) {
//       emit(GetNotificationLogError());
//     }
//   }
// }


