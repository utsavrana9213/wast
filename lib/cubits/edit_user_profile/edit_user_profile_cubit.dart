import 'package:centavizers/helpers/storage_helper.dart';
import 'package:centavizers/helpers/string_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../network_manager/local_storage_cubit.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';

part 'edit_user_profile_state.dart';

class EditUserProfileCubit extends Cubit<EditUserProfileState> {
  EditUserProfileCubit() : super(EditUserProfileInitial());


  editProfile (BuildContext context, imageFile, String fullName, String refferedBy) async {
    
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      emit(EditUserProfileLoading());

      // String phone = mobileNumber.replaceAll('-', '');
       var params = {"name": fullName, "refferedBy": refferedBy};
      RestClient.editProfileApi(file: imageFile, pragma: params).then((value){
        StorageHelper().setProfileImage(value.data?.profilePic??"");
        StorageHelper().setUserName(value.data?.name??"");
        StorageHelper().setUserMobileNumber(value.data?.phoneNumber.toString()??"");
        StorageHelper().setRefBy(value.data?.refferedBy.toString()??"");

        emit(EditUserProfileLoaded());
        context.read<StorageCubit>().updateStorage(
          value.data?.name ?? "",
          value.data?.profilePic ?? "",
          value.data?.phoneNumber.toString() ?? "",
          value.data?.email ?? "",
        );
        toastMessage(value.message??"");
        // Navigator.pushNamedAndRemoveUntil(context, RouteName.bottomBarTabs, (route) => false);
      }).onError((error, stackTrace){
        emit(EditUserProfileError());
      });
    }
  }

}




//class EditUserProfileCubit extends Cubit<EditUserProfileState> {
//   EditUserProfileCubit() : super(EditUserProfileInitial());
//
//
//   editProfile (BuildContext context, imageFile, String fullName, String refferedBy) async {
//
//     if(!await isNetworkAvailable()){
//       toastMessage(AppString.connectYourInternet);
//     }else{
//       emit(EditUserProfileLoading());
//
//       // String phone = mobileNumber.replaceAll('-', '');
//        var params = {"name": fullName, "refferedBy": refferedBy};
//       print("params======>${params}");
//       RestClient.editProfileApi(file: imageFile, pragma: params).then((value){
//         StorageHelper().setProfileImage(value.data?.updatedUser?.profilePic??"");
//         StorageHelper().setUserName(value.data?.updatedUser?.name??"");
//         StorageHelper().setUserMobileNumber(value.data?.updatedUser?.phoneNumber.toString()??"");
//         StorageHelper().setRefBy(value.data?.updatedUser?.refferedBy.toString()??"");
//
//         emit(EditUserProfileLoaded());
//         context.read<StorageCubit>().updateStorage(
//           value.data?.updatedUser?.name ?? "",
//           value.data?.updatedUser?.profilePic ?? "",
//           value.data?.updatedUser?.phoneNumber.toString() ?? "",
//           value.data?.updatedUser?.email ?? "",
//         );
//         toastMessage(value.message??"");
//         // Navigator.pushNamedAndRemoveUntil(context, RouteName.bottomBarTabs, (route) => false);
//       }).onError((error, stackTrace){
//         emit(EditUserProfileError());
//       });
//     }
//   }
//
// }