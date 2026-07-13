import 'package:bloc/bloc.dart';
import 'package:mentra/features/to_do/domain/entities/task_entity.dart';
import 'package:mentra/features/to_do/domain/entities/create_task_entity.dart';
import 'package:mentra/features/to_do/domain/useCases/add_task_use_case.dart';
import 'package:mentra/features/to_do/domain/useCases/delete_task_use_case.dart';
import 'package:mentra/features/to_do/domain/useCases/get_my_tasks_use_case.dart';
import 'package:mentra/features/to_do/domain/useCases/toggle_task_use_case.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_cubit/task_state.dart';

class TasksCubit extends Cubit<TasksState> {
  final GetMyTasksUseCase _getMyTasks;
  final AddTaskUseCase _addTask;
  final DeleteTaskUseCase _deleteTask;
  final ToggleTaskUseCase _toggleTask;

  TasksCubit(
    this._getMyTasks,
    this._addTask,
    this._deleteTask,
    this._toggleTask,
  ) : super(const TasksState());

  Future<void> init() async {
    await fetchTasks();
  }

  List<TaskEntity> getTasksForDate(DateTime date) {
    return state.tasks.where((task) {
      return task.dueDate.year == date.year &&
          task.dueDate.month == date.month &&
          task.dueDate.day == date.day;
    }).toList();
  }

  Future<void> fetchTasks() async {
    emit(state.copyWith(isLoading: true));

    final result = await _getMyTasks();

    result.fold(
      (failure) =>
          emit(state.copyWith(isLoading: false, error: failure.errorMessage)),
      (tasks) {
        final sorted = List<TaskEntity>.from(tasks)
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
        emit(state.copyWith(isLoading: false, tasks: sorted));
      },
    );
  }

  Future<void> addTask(CreateTaskEntity task) async {
    if (state.isAdding) return;

    emit(state.copyWith(isAdding: true));

    final result = await _addTask(task);

    result.fold(
      (failure) =>
          emit(state.copyWith(isAdding: false, error: failure.errorMessage)),
      (newTask) {
        final updated = List<TaskEntity>.from(state.tasks);

        // ✔ insert at top (NO SORT)
        updated.insert(0, newTask);

        emit(state.copyWith(isAdding: false, tasks: updated));
      },
    );
  }

  Future<void> deleteTask(int taskId) async {
    if (state.deletingIds.contains(taskId)) return;

    final updated = state.tasks.where((t) => t.id != taskId).toList();

    emit(
      state.copyWith(
        tasks: updated,
        deletingIds: {...state.deletingIds, taskId},
      ),
    );

    final result = await _deleteTask(taskId);

    result.fold(
      (failure) {
        // rollback
        emit(
          state.copyWith(
            tasks: state.tasks,
            deletingIds: {...state.deletingIds}..remove(taskId),
            error: failure.errorMessage,
          ),
        );
      },
      (_) {
        emit(
          state.copyWith(deletingIds: {...state.deletingIds}..remove(taskId)),
        );
      },
    );
  }

  Future<void> toggleTask(int taskId) async {
    if (state.togglingIds.contains(taskId)) return;

    emit(state.copyWith(togglingIds: {...state.togglingIds, taskId}));

    final tasks = List<TaskEntity>.from(state.tasks);

    final index = tasks.indexWhere((t) => t.id == taskId);
    if (index == -1) return;

    final oldTask = tasks[index];

    // optimistic update
    tasks[index] = oldTask.copyWith(isCompleted: !oldTask.isCompleted);

    emit(state.copyWith(tasks: tasks));

    final result = await _toggleTask(taskId);

    result.fold(
      (failure) {
        // rollback
        final rollback = List<TaskEntity>.from(state.tasks);
        final i = rollback.indexWhere((t) => t.id == taskId);

        if (i != -1) {
          rollback[i] = oldTask;
        }

        emit(
          state.copyWith(
            tasks: rollback,
            togglingIds: {...state.togglingIds}..remove(taskId),
            error: failure.errorMessage,
          ),
        );
      },
      (serverTask) {
        final updated = List<TaskEntity>.from(state.tasks);

        final i = updated.indexWhere((t) => t.id == taskId);

        if (i != -1) {
          updated[i] = serverTask;
        }

        emit(
          state.copyWith(
            tasks: updated,
            togglingIds: {...state.togglingIds}..remove(taskId),
          ),
        );
      },
    );
  }
}
