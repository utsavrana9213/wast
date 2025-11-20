import 'package:centavizers/utils/globle_export_file.dart';
// import 'package:image/image.dart' as img;
//
// Future<File> resizeImage(File originalImage) async {
//   final bytes = await originalImage.readAsBytes();
//   img.Image? image = img.decodeImage(bytes);
//   if (image != null) {
//     final resized = img.copyResize(image, width: 1080);
//     final resizedFile = File(originalImage.path.replaceAll(".jpg", "_resized.jpg"));
//     await resizedFile.writeAsBytes(img.encodeJpg(resized, quality: 85));
//     return resizedFile;
//   }
//   return originalImage;
// }


Future<File> resizeImage(File originalImage) async {
  // Re-pick the image using ImagePicker with imageQuality and maxWidth
  final ImagePicker picker = ImagePicker();

  final XFile? simulated = await picker.pickImage(
    source: ImageSource.gallery,
    preferredCameraDevice: CameraDevice.rear,
    imageQuality: 85,
    maxWidth: 1080,
  );

  if (simulated != null) {
    return File(simulated.path);
  }

  // If re-picking fails, fallback to original
  return originalImage;
}
