part of 'social_google_sig_in_cubit.dart';

@immutable
sealed class SocialGoogleSigInState {}

final class SocialGoogleSigInInitial extends SocialGoogleSigInState {}

final class SocialGoogleSigInLoading extends SocialGoogleSigInState {}

final class SocialGoogleSigInLoaded extends SocialGoogleSigInState {
  final SocialLoginModel socialLogInModel;
  SocialGoogleSigInLoaded(this.socialLogInModel);
}

final class SocialGoogleSigInError extends SocialGoogleSigInState {}
