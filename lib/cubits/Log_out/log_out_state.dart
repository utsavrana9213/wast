
import 'package:flutter/foundation.dart';

@immutable
sealed class LogOutState {}

final class LogOutInitial extends LogOutState {}

final class LogOutLoading extends LogOutState {}

final class LogOutLoaded extends LogOutState {}

final class LogOutError extends LogOutState {}
