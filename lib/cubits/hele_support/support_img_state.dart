import 'dart:io';

abstract class SupportImageState {}

class SupportImageInitial extends SupportImageState {}

class SupportImageLoading extends SupportImageState {}

class SupportImageSuccess extends SupportImageState {
  final List<File> supportImages;
  SupportImageSuccess({required this.supportImages});
}

class SupportImageError extends SupportImageState {
  final String message;
  SupportImageError({required this.message});
}