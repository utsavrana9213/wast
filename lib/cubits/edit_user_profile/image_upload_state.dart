import 'dart:io';

import 'package:flutter/foundation.dart';

@immutable
abstract class EditProfileState {}

class EditProfileInitial extends EditProfileState {}

class EditProfileLoading extends EditProfileState {}

class EditProfileSuccess extends EditProfileState {
  final File? profilePicture;
  EditProfileSuccess({this.profilePicture});
}

class EditProfileError extends EditProfileState {
  final String message;
  EditProfileError({required this.message});
}