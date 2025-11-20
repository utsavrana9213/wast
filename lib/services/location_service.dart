// import 'package:geolocator/geolocator.dart';
// import 'package:permission_handler/permission_handler.dart';
//
//
// Future<Position?> getUserLocation() async {
//   var status = await Permission.location.request();
//   if (status.isDenied || status.isPermanentlyDenied) {
//     print("❌ Location permission denied.");
//     return null;
//   }
//
//   // Check if location services are enabled
//   bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//   if (!serviceEnabled) {
//     print("📵 Location services are disabled.");
//     return null;
//   }
//
//   // Request for high accuracy location
//   return  await Geolocator.getCurrentPosition(
//     desiredAccuracy: LocationAccuracy.bestForNavigation,
//   );
//
//
// }
//
//
//
//
