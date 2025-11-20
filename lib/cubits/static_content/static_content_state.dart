import 'package:flutter/foundation.dart';
import '../../models/setting_model/static_content_model.dart';

@immutable
sealed class StaticContentState {}

final class StaticContentInitial extends StaticContentState {}

final class StaticContentLoading extends StaticContentState {}

final class StaticContentLoaded extends StaticContentState {
  final StaticContentModel staticContentModel;
  StaticContentLoaded(this.staticContentModel);
}


final class StaticContentError extends StaticContentState {}
