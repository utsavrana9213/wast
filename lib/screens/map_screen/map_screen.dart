import 'dart:async';
import 'package:centavizers/helpers/dimens_helper.dart';
import 'package:centavizers/helpers/storage_helper.dart';
import 'package:centavizers/utils/globle_context.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../helpers/color_helper.dart';
import '../../models/wallet_model/near_by_reward.dart';

class MapDialogContent extends StatefulWidget {
  final List<Location>? locations;
  const MapDialogContent({super.key,required this.locations});

  @override
  State<MapDialogContent> createState() => _MapDialogContentState();
}

class _MapDialogContentState extends State<MapDialogContent> {
  final Completer<GoogleMapController> _controller = Completer();

  String? currentLat;
  String? currentLng;
  CameraPosition? _initialPosition;
  final Set<Circle> _circles = {};
  final Set<Marker> _markers = {};
  MapType _currentMapType = MapType.normal;

  @override
  void initState() {
    super.initState();
    getMapInit();
  }


  getMapInit(){
    currentLat = StorageHelper().getLat();
    currentLng = StorageHelper().getLong();
    final lat = double.tryParse(currentLat ?? '0') ?? 0.0;
    final lng = double.tryParse(currentLng ?? '0') ?? 0.0;

    _initialPosition = CameraPosition(target: LatLng(lat, lng), zoom: 14.0);

    _circles.add(Circle(
      circleId: const CircleId("current_location"),
      center: LatLng(lat, lng),
      radius: DimensHelper.dimens_120,
      fillColor: Colors.blue.withOpacity(0.4),
      strokeColor: Colors.blueAccent,
      strokeWidth: 2,
    ));


    _markers.add(
      Marker(
        markerId: const MarkerId('current_location_marker'),
        position: LatLng(lat, lng),
        infoWindow: const InfoWindow(title: 'You are here'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      ),
    );

    for (int i = 0; i < widget.locations!.length; i++) {
      final location = widget.locations?[i];
      if (location?.lat != null && location?.long != null) {
        _markers.add(
          Marker(
            markerId: MarkerId('location_$i'),
            position: LatLng(location?.lat??0.0, location?.long??0.0),
            infoWindow: InfoWindow(title: location?.place ?? 'Unknown'),
          ),
        );
      }
    }


    setState(() {});
  }

  LatLngBounds boundsFromLatLngList(List<LatLng> list) {
    double? x0, x1, y0, y1;
    for (LatLng latLng in list) {
      if (x0 == null) {
        x0 = x1 = latLng.latitude;
        y0 = y1 = latLng.longitude;
      }
      else {
        if (latLng.latitude > x1!) x1 = latLng.latitude;
        if (latLng.latitude < x0) x0 = latLng.latitude;
        if (latLng.longitude > y1!) y1 = latLng.longitude;
        if (latLng.longitude < y0!) y0 = latLng.longitude;
      }
    }

    return LatLngBounds(
      northeast: LatLng(x1!, y1!),
      southwest: LatLng(x0!, y0!),
    );
  }




  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(DimensHelper.dimens_18),
        child: Stack(
          children: [
            SizedBox(
              height: context.globalSize.height/2.0,
              width: double.maxFinite,
              child: _buildMapWidget(),
            ),
            Positioned(
                top: 0,
                left: 0,
                child: _buildMapTypeSelectionButton())
          ],
        ),
      ),
    );
  }


  //-----map widget here-------

  _buildMapWidget(){
    return GoogleMap(
      circles: _circles,
      // onMapCreated: (GoogleMapController controller) {
      //   _controller.complete(controller);
      //   final List<LatLng> markerPositions = _markers.map((m) => m.position).toList();
      //   if (markerPositions.length > 1) {
      //     final bounds = boundsFromLatLngList(markerPositions);
      //     controller.animateCamera(CameraUpdate.newLatLngBounds(bounds, 50));
      //   } else if (markerPositions.isNotEmpty) {
      //     // print("markerPositions.first----->${markerPositions.first}");
      //     controller.animateCamera(CameraUpdate.newLatLng(markerPositions.first));
      //   }
      // },

      onMapCreated: (GoogleMapController controller) {
        _controller.complete(controller);
        controller.animateCamera(
          CameraUpdate.newLatLng(
            LatLng(
              double.tryParse(currentLat.toString()) ?? 0.0,
              double.tryParse(currentLng.toString()) ?? 0.0,
            ),
          ),
        );
      },
      mapType : _currentMapType,
      initialCameraPosition: _initialPosition ?? const CameraPosition(target: LatLng(0.0, 0.0), zoom: 11.5),
      markers: _markers,
      myLocationButtonEnabled: false,
    );
  }

  //-------flat_button_toggle----

  Widget _buildMapTypeSelectionButton() {
    return PopupMenuButton<MapType>(
      icon: onMapButtons(icon: CupertinoIcons.map_fill),
      tooltip: "Map type",
      onSelected: (MapType result) {setState(() => _currentMapType = result);},
      itemBuilder: (BuildContext context) => <PopupMenuEntry<MapType>>[
        const PopupMenuItem<MapType>(
          value: MapType.normal,
          child: Text('Normal'),
        ),
        const PopupMenuItem<MapType>(
          value: MapType.satellite,
          child: Text('Satellite'),
        ),
        const PopupMenuItem<MapType>(
          value: MapType.hybrid,
          child: Text('Hybrid'),
        ),
        const PopupMenuItem<MapType>(
          value: MapType.terrain,
          child: Text('Terrain'),
        ),
      ],
    );
  }

}








onMapButtons({icon}){
  return Container(
    padding: const EdgeInsets.all(DimensHelper.dimens_6),
    decoration: BoxDecoration(
      color: ColorHelper.secondaryColor,
      borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
    ),
    child:  Icon(icon, size: DimensHelper.dimens_26, color: ColorHelper.black),
  );
}




// for (int i = 0; i < locationTestingList!.length; i++) {
//   final location = locationTestingList?[i];
//   if (location?['lat'] != null && location?['long'] != null) {
//     _markers.add(
//       Marker(
//         markerId: MarkerId('location_$i'),
//         position: LatLng(location?['lat']??0.0, location?['long']??0.0),
//         infoWindow: InfoWindow(title: location?['place'] ?? 'Unknown'),
//       ),
//     );
//   }
// }

// List locationTestingList = [
//   {"lat": 37.787184, "long": -122.406417, "place": "150m North of current location"},
//   {"lat": 37.786684, "long": -122.405367, "place": "150m North-East of current location"},
//   {"lat": 37.785834, "long": -122.404967, "place": "150m East of current location"},
//   {"lat": 37.784484, "long": -122.405367, "place": "150m South-East of current location"},
//   {"lat": 37.784484, "long": -122.406417, "place": "150m South of current location"},
//   {"lat": 37.785834, "long": -122.407867, "place": "150m West of current location"},
//   {"lat": 37.787184, "long": -122.407467, "place": "150m North-West of current location"}
// ];