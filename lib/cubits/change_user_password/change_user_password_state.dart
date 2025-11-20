
import 'package:flutter/foundation.dart';

@immutable
sealed class ChangePasswordState {}

final class ChangePasswordInitial extends ChangePasswordState {}

final class ChangePasswordIsLoading extends ChangePasswordState {}

final class ChangePasswordLoaded extends ChangePasswordState {}

final class ChangePasswordError extends ChangePasswordState {}
