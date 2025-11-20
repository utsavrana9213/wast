import 'package:centavizers/network_manager/rest_client.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/home_model/user_goal_model.dart';
part 'target_goal_state.dart';

class TargetGoalCubit extends Cubit<TargetGoalState> {
  TargetGoalCubit() : super(TargetGoalInitial());

  var goalValue = "0";
  Future<void> targetedGoal() async {
    emit(TargetGoalLoading());

    try {
      final value = await RestClient.getTargetGoal();
      goalValue = value.data.toString()??"0";
        emit(TargetGoalLoaded(value));


    } catch (error) {
      emit(TargetGoalError());
    }
  }

}
