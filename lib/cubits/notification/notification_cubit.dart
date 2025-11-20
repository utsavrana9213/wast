// import 'package:bloc/bloc.dart';
// import 'package:meta/meta.dart';
// import '../../models/notification.dart';
// import '../../network_manager/rest_client.dart';
// import '../../utils/connectivity.dart';
// part 'faq_state.dart';
//
// class NotificationCubit extends Cubit<NotificationState> {
//   NotificationCubit() : super(NotificationInitial());
//
//   getNotifications () async {
//     if(!await isNetworkAvailable()){
//       emit(NotificationNetworkError());
//     }else{
//       emit(NotificationLoading());
//
//       RestClient.notifications().then((value){
//         emit(NotificationLoaded(value));
//       }).onError((error, stackTrace){
//         emit(NotificationError());
//       });
//
//     }
//   }
//
// }
