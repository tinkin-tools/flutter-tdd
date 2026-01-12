import 'package:collection/collection.dart';
import 'package:mobile_app/data/models/update_task_dto.dart';
import '../models/create_task_dto.dart';
import '../models/status_enum.dart';
import '../models/task_model.dart';

class TaskService {
  final List<TaskModel> _tasks = [
    TaskModel(
      id: '1',
      title: 'Configurar proyecto',
      description: 'Configurar el proyecto Flutter con la estructura base',
      code: 'TASK-001',
      status: StatusEnum.done,
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
      updatedAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    TaskModel(
      id: '2',
      title: 'Implementar autenticación',
      description: 'Agregar login y registro de usuarios',
      code: 'TASK-002',
      status: StatusEnum.inProgress,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    TaskModel(
      id: '3',
      title: 'Diseñar pantalla principal',
      description: 'Crear el diseño de la pantalla de inicio',
      code: 'TASK-003',
      status: StatusEnum.todo,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      updatedAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    TaskModel(
      id: '4',
      title: 'Agregar tests unitarios',
      description: 'Escribir tests para los servicios principales',
      code: 'TASK-004',
      status: StatusEnum.todo,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    TaskModel(
      id: '5',
      title: 'Integrar notificaciones push',
      description: 'Configurar Firebase Cloud Messaging',
      code: 'TASK-005',
      status: StatusEnum.inProgress,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: DateTime.now(),
    ),
  ];
  int _idCounter = 6;

  Future<List<TaskModel>> filterTasks({
    StatusEnum? status,
    String? query,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    var result = List<TaskModel>.from(_tasks);

    if (status != null) {
      result = result.where((task) => task.status == status).toList();
    }

    if (query != null && query.isNotEmpty) {
      final lowerQuery = query.toLowerCase();
      result =
          result.where((task) {
            return task.title.toLowerCase().contains(lowerQuery) ||
                task.description.toLowerCase().contains(lowerQuery) ||
                task.code.toLowerCase().contains(lowerQuery);
          }).toList();
    }

    return result;
  }

  Future<TaskModel> createTask(CreateTaskDto dto) async {
    await Future.delayed(const Duration(milliseconds: 400));

    final existingTask = _tasks.firstWhereOrNull(
      (task) => task.code == dto.code,
    );
    if (existingTask != null) {
      throw Exception('Ya existe una tarea con el codigo ${dto.code}');
    }

    final now = DateTime.now();
    final newTask = TaskModel(
      id: (_idCounter++).toString(),
      title: dto.title,
      description: dto.description,
      code: dto.code,
      status: dto.status,
      createdAt: now,
      updatedAt: now,
    );

    _tasks.add(newTask);
    return newTask;
  }

  Future<TaskModel> updateTask(UpdateTaskDto dto) async {
    await Future.delayed(const Duration(milliseconds: 400));

    for (int i = 0; i < _tasks.length; i++) {
      final task = _tasks[i];

      if (task.id == dto.id) {
        if (task.status == StatusEnum.done) {
          throw Exception('No se puede actualizar una tarea finalizada');
        }

        final updatedTask = task.copyWith(
          title: dto.title ?? task.title,
          description: dto.description ?? task.description,
          status: dto.status ?? task.status,
          updatedAt: DateTime.now(),
        );
        _tasks[i] = updatedTask;

        return updatedTask;
      }
    }

    throw Exception('No se encontro la tarea con id ${dto.id}');
  }

  Future<TaskModel> deleteTask(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));

    final index = _tasks.indexWhere((task) => task.id == id);
    if (index == -1) {
      throw Exception('No se encontro la tarea con id $id');
    }

    final deletedTask = _tasks[index];
    _tasks.removeAt(index);

    return deletedTask;
  }
}
