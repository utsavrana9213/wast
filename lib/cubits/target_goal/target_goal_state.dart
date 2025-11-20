part of 'target_goal_cubit.dart';

@immutable
sealed class TargetGoalState {}

final class TargetGoalInitial extends TargetGoalState {}
final class TargetGoalLoading extends TargetGoalState {}
final class TargetGoalLoaded extends TargetGoalState {
  final UserGoalModel goalModel;
 TargetGoalLoaded(this.goalModel);
}
final class TargetGoalError extends TargetGoalState {}
