part of 'edit_user_profile_cubit.dart';

@immutable
sealed class EditUserProfileState {}

final class EditUserProfileInitial extends EditUserProfileState {}

final class EditUserProfileLoading extends EditUserProfileState {}

final class EditUserProfileLoaded extends EditUserProfileState {}

final class EditUserProfileError extends EditUserProfileState {}
