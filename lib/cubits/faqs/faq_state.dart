import 'package:flutter/foundation.dart';
import '../../models/setting_model/faq_model.dart';

@immutable
sealed class FAQState {}

final class FAQInitial extends FAQState {}

final class FAQNetworkError extends FAQState {}

final class FAQLoading extends FAQState {}

final class FAQLoaded extends FAQState {
  final FAQModel faqModel;
  FAQLoaded(this.faqModel);
}

final class FAQError extends FAQState {}
