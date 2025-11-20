import 'package:centavizers/models/home_model/bar_chart_model.dart';
import 'package:flutter/material.dart';

@immutable
sealed class BarChartState {}

final class BarChartInitial extends BarChartState {}

final class BarChartLoading extends BarChartState {}

final class BarChartLoaded extends BarChartState {
  final BarCharModel barCharModel;
  BarChartLoaded(this.barCharModel);
}


final class BarChartError extends BarChartState {}
