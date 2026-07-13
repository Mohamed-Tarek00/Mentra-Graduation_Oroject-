import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'timer_state.dart';

class TimerCubit extends Cubit<TimerState> {
  TimerCubit() : super(TimerState.initial());

  Timer? _timer;

  void init(int minutes) {
    final total = minutes * 60;

    emit(
      TimerState(
        remainingSeconds: total,
        totalSeconds: total,
        isRunning: false,
        isPaused: false,
      ),
    );
  }

  void start() {
    _timer?.cancel();

    emit(state.copyWith(isRunning: true, isPaused: false));

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.remainingSeconds > 0) {
        final newRemaining = state.remainingSeconds - 1;
        if (newRemaining == 0) {
          timer.cancel();
          emit(state.copyWith(remainingSeconds: 0, isRunning: false));
        } else {
          emit(state.copyWith(remainingSeconds: newRemaining));
        }
      } else {
        timer.cancel();
        emit(state.copyWith(isRunning: false));
      }
    });
  }

  void pause() {
    _timer?.cancel();
    emit(state.copyWith(isRunning: false, isPaused: true));
  }

  void resume() {
    start();
  }

  void toggle() {
    state.isRunning ? pause() : start();
  }

  void restart() {
    _timer?.cancel();

    emit(
      state.copyWith(
        remainingSeconds: state.totalSeconds,
        isRunning: false,
        isPaused: false,
      ),
    );
  }

  void stop() {
    _timer?.cancel();
    emit(state.copyWith(isRunning: false, isPaused: false));
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
