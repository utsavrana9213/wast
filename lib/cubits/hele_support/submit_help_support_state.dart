part of 'submit_help_support_cubit.dart';

@immutable
sealed class SubmitHelpSupportState {}

final class SubmitHelpSupportInitial extends SubmitHelpSupportState {}

final class SubmitHelpSupportLoading extends SubmitHelpSupportState {}

final class SubmitHelpSupportLoaded extends SubmitHelpSupportState {}

final class SubmitHelpSupportError extends SubmitHelpSupportState {}
