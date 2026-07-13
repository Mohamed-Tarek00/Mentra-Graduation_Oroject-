part of 'timer_cubit.dart';

class TimerState extends Equatable {
  final int remainingSeconds;
  final int totalSeconds;
  final bool isRunning;
  final bool isPaused;

  const TimerState({
    required this.remainingSeconds,
    required this.totalSeconds,
    required this.isRunning,
    required this.isPaused,
  });

  double get progress => remainingSeconds / totalSeconds;

  String get formattedTime {
    final min = remainingSeconds ~/ 60;
    final sec = remainingSeconds % 60;

    return "${min.toString().padLeft(2, '0')}:"
        "${sec.toString().padLeft(2, '0')}";
  }

  factory TimerState.initial() {
    return const TimerState(
      remainingSeconds: 0,
      totalSeconds: 0,
      isRunning: false,
      isPaused: false,
    );
  }

  TimerState copyWith({
    int? remainingSeconds,
    int? totalSeconds,
    bool? isRunning,
    bool? isPaused,
  }) {
    return TimerState(
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      totalSeconds: totalSeconds ?? this.totalSeconds,
      isRunning: isRunning ?? this.isRunning,
      isPaused: isPaused ?? this.isPaused,
    );
  }

  @override
  List<Object?> get props => [
    remainingSeconds,
    totalSeconds,
    isRunning,
    isPaused,
  ];
}
