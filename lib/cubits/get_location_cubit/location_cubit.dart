import 'package:centavizers/helpers/storage_helper.dart';
import 'package:centavizers/helpers/string_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'location_cubit_state.dart';

class LocationCubit extends Cubit<LocationState> {
  LocationCubit() : super(LocationInitial());

  Future<void> getCurrentLocation() async {
    emit(LocationLoading());

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        emit(LocationError(AppString.locationServicesDisabled));
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          emit(LocationError(AppString.locationPermissionDenied));
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        emit(LocationError(AppString.locationPermanentlyDenied));
        await Geolocator.openAppSettings();
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
     desiredAccuracy: LocationAccuracy.high,
   );

      List<Placemark> placemarks = await placemarkFromCoordinates(position.latitude??0.0, position.longitude ?? 0.0);
      Placemark place = placemarks.first;
      String fullAddress = '${place.name}, ${place.street}, ${place.subLocality}, ${place.locality}, ${place.administrativeArea}, ${place.postalCode}, ${place.country}';
      StorageHelper().setLocation(fullAddress??"");
      StorageHelper().setLat(position.latitude.toString());
      StorageHelper().setLong(position.longitude.toString());
      emit(LocationLoaded(
          position.latitude,
          position.longitude,
          fullAddress
      ));
    } catch (e) {
      emit(LocationError('Failed to get location: $e'));
    }
  }
}


