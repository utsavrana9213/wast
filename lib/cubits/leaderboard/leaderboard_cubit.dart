import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/leaderboard/leaderboard_model.dart';
import '../../network_manager/rest_client.dart';

part 'leaderboard_state.dart';

enum LeaderboardMetric { steps, distance, calories }

class LeaderboardCubit extends Cubit<LeaderboardState> {
  LeaderboardCubit() : super(LeaderboardInitial());

  LeaderboardModel? _model;
  LeaderboardMetric _metric = LeaderboardMetric.steps;

  LeaderboardMetric get metric => _metric;

  Future<void> fetch() async {
    emit(LeaderboardLoading());
    try {
      final res = await RestClient.getLeaderboard();
      _model = res;
      emit(LeaderboardLoaded(
        model: res,
        metric: _metric,
      ));
    } catch (e) {
      emit(LeaderboardError('Unable to fetch leaderboard'));
    }
  }

  Future<void> refresh() async {
    await fetch();
  }

  void setMetric(LeaderboardMetric metric) {
    _metric = metric;
    if (_model != null) {
      emit(LeaderboardLoaded(model: _model!, metric: _metric));
    }
  }
}


