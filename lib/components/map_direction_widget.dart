import 'package:centavizers/utils/globle_export_file.dart';

Future<void> openMapWithDirections({
  required double fromLat,
  required double fromLng,
  required double toLat,
  required double toLng}) async {
  final availableMaps = await MapLauncher.installedMaps;
  if (availableMaps.isNotEmpty) {
    await availableMaps.first.showDirections(
      destination: Coords(toLat, toLng),
      origin: Coords(fromLat, fromLng),
      directionsMode: DirectionsMode.driving,
    );
  } else {
    toastMessage("something wants wrong please try after some time.");
  }
}



// import 'package:url_launcher/url_launcher.dart';
//
// Future<void> openGoogleMapDirections({
//   required double startLat,
//   required double startLng,
//   required double endLat,
//   required double endLng,
// }) async {
//   final Uri url = Uri.parse(
//     'https://www.google.com/maps/dir/?api=1&origin=$startLat,$startLng&destination=$endLat,$endLng&travelmode=driving',
//   );
//
//   if (await canLaunchUrl(url)) {
//     await launchUrl(url, mode: LaunchMode.externalApplication);
//   } else {
//     throw 'Could not launch $url';
//   }
// }

