import 'package:flutter/material.dart';

import '../../../models/home_model/graph_model.dart';

@immutable
sealed class GraphState {}

final class GraphInitial extends GraphState {}

final class GraphLoading extends GraphState {}

final class GraphLoaded extends GraphState {
  final GraphModel graphModel;
  GraphLoaded(this.graphModel);
}


final class GraphError extends GraphState {}
