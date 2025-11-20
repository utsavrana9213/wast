import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:timeago/timeago.dart' as timeago;

class LastApiCallCubit extends Cubit<String> {
  DateTime? lastApiCallTime;

  LastApiCallCubit() : super("not synced yet") {
    _startTimer();
  }

  void makeApiCall() {
    lastApiCallTime = DateTime.now();
    emit("Just now");
  }

  void _startTimer() {
    Stream.periodic(const Duration(seconds: 30)).listen((_) {
      if (lastApiCallTime != null) {
        emit(timeago.format(lastApiCallTime!));
      }
    });
  }
}
