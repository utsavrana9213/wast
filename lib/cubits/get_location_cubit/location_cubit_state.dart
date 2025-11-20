import 'package:flutter/material.dart';

@immutable
abstract class LocationState {}

class LocationInitial extends LocationState {}

class LocationLoading extends LocationState {}

class LocationLoaded extends LocationState {
  final double latitude;
  final double longitude;
  final String? fullAddress;

  LocationLoaded(this.latitude, this.longitude, this.fullAddress);
}

class LocationError extends LocationState {
  final String message;
  LocationError(this.message);
}