import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../helpers/string_helper.dart';
import '../../utils/connectivity.dart';
import '../../utils/toast_message.dart';
import 'image_upload_state.dart';

class EditProfileCubit extends Cubit<EditProfileState> {
  EditProfileCubit() : super(EditProfileInitial());

  Future<void> pickAndCropProfileImage({pickerSource, context}) async {
    try {
      if (!await isNetworkAvailable()) {
        toastMessage(AppString.connectYourInternet);
        return;
      }

      if (pickerSource == ImageSource.camera) {
        final status = await Permission.camera.request();
        if (!status.isGranted) {
          await cameraPermissionWidget(context: context, sourceName: "cam");
          emit(EditProfileInitial());
          return;
        }
      }
      else if (pickerSource == ImageSource.gallery) {
        bool hasPermission = await _requestGalleryPermissions(context);
        if (!hasPermission) {
          await cameraPermissionWidget(context: context,sourceName: "gel");
          emit(EditProfileInitial());
          return;
        }
      }

      emit(EditProfileLoading());

      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: pickerSource ?? ImageSource.gallery,
        imageQuality:50,
        maxWidth: 1080);

      if (image != null) {
        File imageFile = File(image.path);
        // File resizedImageFile = await resizeImage(imageFile);

        File? croppedImage = await _cropImage(imageFile: imageFile);

        if (croppedImage != null) {
          emit(EditProfileSuccess(profilePicture: croppedImage));
        }
        else {
          emit(EditProfileInitial());
        }
      } else {
        emit(EditProfileInitial());
      }
    } catch (e) {
      print("error ===>${e.toString()}");
      emit(EditProfileError(message: "Error picking/cropping image: $e"));
    }
  }



  Future<File?> _cropImage({required File imageFile}) async {
    try {
      final CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: imageFile.path,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Image',
            toolbarColor: Colors.white,
            toolbarWidgetColor: Colors.black,
            initAspectRatio: CropAspectRatioPreset.square,
            lockAspectRatio: true,
          ),
          IOSUiSettings(
            title: 'Crop Image',
            aspectRatioLockEnabled: true,
            rotateButtonsHidden: true,
            rotateClockwiseButtonHidden: true,
            resetButtonHidden: true,
          ),
        ],
      );

      if (croppedFile != null) {
        return File(croppedFile.path);
      }
    } catch (e) {
      debugPrint('Error cropping image: $e');
    }
    return null;
  }
}


Future<bool> _requestGalleryPermissions(BuildContext context) async {
  if (Platform.isAndroid) {
    final storagePermission = await Permission.photos.request();
    final legacyStorage = await Permission.storage.request();
    if (!storagePermission.isGranted && !legacyStorage.isGranted) {
      // await cameraPermissionWidget(context: context);
      return false;
    }
  } else if (Platform.isIOS) {
    final photoPermission = await Permission.photos.request();
    if (!photoPermission.isGranted) {
      // await cameraPermissionWidget(context: context);
      return false;
    }
  }
  return true;
}


 cameraPermissionWidget({sourceName, context}){
  return showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: sourceName == "cam"
          ? const Text('Camera Access Needed')
          : const Text('Photo/Gallery Access Needed'),
      content: sourceName == "cam"
        ? const Text('We need access to your camera to let you take profile pictures.')
        : const Text('We need access to your phone gallery to let you select profile pictures.'),
      actions: [
        TextButton(
          child: const Text('Cancel'),
          onPressed: () => Navigator.of(context).pop(),
        ),
        TextButton(
          child: const Text('Allow'),
          onPressed: () async {
            Navigator.of(context).pop();
            await openAppSettings();
          },
        ),
      ],
    ),
  );
}




// class EditProfileCubit extends Cubit<EditProfileState> {
//   EditProfileCubit() : super(EditProfileInitial());
//   Future<void> pickAndCropProfileImage({pickerSource}) async {
//     try {
//       if (!await isNetworkAvailable()) {
//         toastMessage(AppString.connectYourInternet);
//         return;
//       }
//       emit(EditProfileLoading());
//       final ImagePicker picker = ImagePicker();
//       final XFile? image = await picker.pickImage(source: pickerSource ?? ImageSource.gallery);
//
//       if (image != null) {
//         File imageFile = File(image.path);
//           emit(EditProfileSuccess(profilePicture: imageFile));
//       } else {
//         emit(EditProfileInitial());
//       }
//     } catch (e) {
//       emit(EditProfileError(message: "Error picking image: $e"));
//     }
//   }
//
