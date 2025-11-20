part of 'social_apple_sign_in_cubit.dart';

@immutable
sealed class SocialAppleSignInState {}

final class SocialAppleSignInInitial extends SocialAppleSignInState {}

final class SocialAppleSignInLoading extends SocialAppleSignInState {}

final class SocialAppleSignInLoaded extends SocialAppleSignInState {
  final SocialLoginModel socialLogInModel;
  SocialAppleSignInLoaded(this.socialLogInModel);
}

final class SocialAppleSignInError extends SocialAppleSignInState {}

