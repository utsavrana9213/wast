import 'package:flutter/foundation.dart';

@immutable
sealed class DeleteAccountState {}

final class DeleteAccountInitial extends DeleteAccountState {}

final class DeleteAccountLoading extends DeleteAccountState {}

final class DeleteAccountLoaded extends DeleteAccountState {}

final class DeleteAccountError extends DeleteAccountState {}
