import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mobile_app/core/core.dart';
import 'package:mobile_app/data/data.dart';

@injectable
class TaskStore extends Cubit<TaskState> {
  final TaskService _taskService;
  final ToastService _toastService;

  TaskStore(this._taskService, this._toastService) : super(TaskState.empty());

  Future<void> fetchTasks({StatusEnum? status, String? query}) async {
    try {
      final tasks = await _taskService.filterTasks(
        status: status,
        query: query,
      );

      emit(state.copyWith(tasks: tasks, statuses: state.statuses));
    } catch (e) {
      _toastService.showError('Error al obtener tareas');
    }
  }

  Future<void> createTask(CreateTaskDto dto) async {
    try {
      final newTask = await _taskService.createTask(dto);
      final updatedTasks = [...state.tasks, newTask];
      emit(state.copyWith(tasks: updatedTasks));
      _toastService.showSuccess('Tarea creada exitosamente');
    } catch (e) {
      _toastService.showError('Error al crear la tarea');
    }
  }

  Future<void> updateTask(UpdateTaskDto dto) async {
    try {
      final task = await _taskService.updateTask(dto);
      final updatedTasks =
          state.tasks.map((t) => t.id == dto.id ? task : t).toList();
      emit(state.copyWith(tasks: updatedTasks));
      _toastService.showSuccess('Tarea actualizada exitosamente');
    } catch (e) {
      _toastService.showError('Error al actualizar la tarea');
    }
  }

  Future<void> deleteTask(String id) async {
    try {
      final deletedTask = await _taskService.deleteTask(id);
      final tasks = state.tasks.where((t) => t.id != deletedTask.id).toList();
      emit(state.copyWith(tasks: tasks));
      _toastService.showSuccess('Tarea eliminada exitosamente');
    } catch (e) {
      _toastService.showError('Error al eliminar la tarea');
    }
  }
}
