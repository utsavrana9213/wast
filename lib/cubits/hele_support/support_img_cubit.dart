import 'dart:io';
import 'package:centavizers/cubits/hele_support/support_img_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class SupportImageCubit extends Cubit<SupportImageState> {
  SupportImageCubit() : super(SupportImageInitial());

  File? selectedImage;

  Future<void> pickAndCropSupportImage() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);

      if (image != null) {
        File imageFile = File(image.path);
        // File? croppedImage = await _cropImage(imageFile: imageFile);
        // selectedImage = croppedImage ?? imageFile;
        selectedImage =  imageFile;

        emit(SupportImageSuccess(supportImages: [selectedImage!]));
      }
    } catch (e) {
      emit(SupportImageError(message: "Error picking image: $e"));
      print("Error picking image: $e");
    }
  }

  void removeImage() {
    selectedImage = null;
    emit(SupportImageInitial());
  }

  // Future<File?> _cropImage({required File imageFile}) async {
  //   try {
  //     final CroppedFile? croppedFile = await ImageCropper().cropImage(
  //       sourcePath: imageFile.path,
  //       aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
  //       uiSettings: [
  //         AndroidUiSettings(
  //           toolbarTitle: 'Crop Image',
  //           toolbarColor: Colors.blue,
  //           toolbarWidgetColor: Colors.white,
  //           lockAspectRatio: false,
  //         ),
  //         IOSUiSettings(title: 'Crop Image'),
  //       ],
  //     );
  //
  //     return croppedFile != null ? File(croppedFile.path) : null;
  //   } catch (e) {
  //     print('Error cropping image: $e');
  //     return null;
  //   }
  // }
}


// class SupportImageCubit extends Cubit<SupportImageState> {
//   SupportImageCubit() : super(SupportImageInitial());
//
//   List<File> selectedImages = [];
//
//   Future<void> pickAndCropSupportImages({bool isAddingMore = false}) async {
//     try {
//       final ImagePicker picker = ImagePicker();
//       final List<XFile>? images = await picker.pickMultiImage();
//
//       if (images != null && images.isNotEmpty) {
//         List<File> croppedImages = [];
//
//         for (XFile image in images) {
//           File imageFile = File(image.path);
//           File? croppedImage = await _cropImage(imageFile: imageFile);
//           croppedImages.add(croppedImage ?? imageFile);
//         }
//
//         if (isAddingMore) {
//           selectedImages.addAll(croppedImages);
//         } else {
//           selectedImages = croppedImages; // Replace existing images
//         }
//
//         emit(SupportImageSuccess(supportImages: selectedImages));
//       }
//     } catch (e) {
//       emit(SupportImageError(message: "Error picking images: $e"));
//       print("Error picking images: $e");
//     }
//   }
//
//   void removeImage(int index) {
//     selectedImages.removeAt(index);
//     emit(SupportImageSuccess(supportImages: selectedImages));
//   }
//
//   Future<File?> _cropImage({required File imageFile}) async {
//     try {
//       final CroppedFile? croppedFile = await ImageCropper().cropImage(
//         sourcePath: imageFile.path,
//         aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
//         uiSettings: [
//           AndroidUiSettings(
//             toolbarTitle: 'Crop Image',
//             toolbarColor: Colors.blue,
//             toolbarWidgetColor: Colors.white,
//             lockAspectRatio: false,
//           ),
//           IOSUiSettings(title: 'Crop Image'),
//         ],
//       );
//
//       return croppedFile != null ? File(croppedFile.path) : null;
//     } catch (e) {
//       print('Error cropping image: $e');
//       return null;
//     }
//   }
//
// }
