import 'package:flutter/material.dart';

import '../../../models/sync_model/get_health_filtered_model.dart';

@immutable
sealed class GetHealthDateState {}

final class GetHealthDateInitial extends GetHealthDateState {}

final class GetHealthDateLoading extends GetHealthDateState {}

final class GetHealthDateLoaded extends GetHealthDateState {
  final HealthFilterModel healthFilterModel;
  GetHealthDateLoaded(this.healthFilterModel);
}


final class GetHealthDateError extends GetHealthDateState {}
