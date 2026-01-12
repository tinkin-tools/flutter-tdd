import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/core.dart';
import 'package:mobile_app/data/data.dart';
import 'package:mocktail/mocktail.dart';

class TaskServiceMock extends Mock implements TaskService {}

class ToastServiceMock extends Mock implements ToastService {}

void main() {
  late TaskService taskService;
  late ToastService toastService;
  late TaskStore taskStore;

  group('TaskStore', () {
    setUp(() {
      taskService = TaskServiceMock();
      toastService = ToastServiceMock();
      taskStore = TaskStore(taskService, toastService);

      registerFallbackValue(StatusEnum.todo);
      registerFallbackValue(
        CreateTaskDto(
          title: '',
          description: '',
          code: '',
          status: StatusEnum.todo,
        ),
      );
    });

    test('should emit List<TaskModel> when call fetchTasks', () async {
      // Arrange
      when(() => taskService.filterTasks()).thenAnswer(
        (_) async => [
          TaskModel(
            id: '1',
            title: 'Task 1',
            description: 'Description 1',
            code: 'TASK-001',
            status: StatusEnum.done,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
          TaskModel(
            id: '2',
            title: 'Task 2',
            description: 'Description 2',
            code: 'TASK-002',
            status: StatusEnum.inProgress,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        ],
      );

      // Act
      await taskStore.fetchTasks();

      // Assert
      expect(taskStore.state.tasks, isA<List<TaskModel>>());
      expect(taskStore.state.tasks, isNotEmpty);
      expect(taskStore.state.tasks.length, 2);

      final firstTask = taskStore.state.tasks[0];
      expect(firstTask.id, '1');
      expect(firstTask.title, 'Task 1');
      expect(firstTask.description, 'Description 1');
      expect(firstTask.code, 'TASK-001');
      expect(firstTask.status, StatusEnum.done);
      expect(firstTask.createdAt, isA<DateTime>());
      expect(firstTask.updatedAt, isA<DateTime>());

      final secondTask = taskStore.state.tasks[1];
      expect(secondTask.id, '2');
      expect(secondTask.title, 'Task 2');
      expect(secondTask.description, 'Description 2');
      expect(secondTask.code, 'TASK-002');
      expect(secondTask.status, StatusEnum.inProgress);
      expect(secondTask.createdAt, isA<DateTime>());
      expect(secondTask.updatedAt, isA<DateTime>());
    });

    test('should call service when call fetchTasks with status done', () async {
      // Arrange
      when(
        () => taskService.filterTasks(
          status: any(named: 'status', that: isA<StatusEnum>()),
        ),
      ).thenAnswer((_) async => []);

      // Act
      await taskStore.fetchTasks(status: StatusEnum.done);

      // Assert
      verify(() => taskService.filterTasks(status: StatusEnum.done)).called(1);
    });

    test('should call service when call fetchTasks with query', () async {
      // Arrange
      when(
        () => taskService.filterTasks(
          query: any(named: 'query', that: isA<String>()),
        ),
      ).thenAnswer((_) async => []);

      // Act
      await taskStore.fetchTasks(query: 'TASK');

      // Assert
      verify(() => taskService.filterTasks(query: 'TASK')).called(1);
    });

    test('should show toast when fetchTasks fails', () async {
      // Arrange
      when(
        () => taskService.filterTasks(
          status: any(named: 'status', that: isA<StatusEnum>()),
          query: any(named: 'query', that: isA<String>()),
        ),
      ).thenThrow(Exception('Error al obtener tareas'));

      // Act
      await taskStore.fetchTasks(status: StatusEnum.inProgress, query: 'TASK');

      // Assert
      verify(() => toastService.showError('Error al obtener tareas')).called(1);
    });

    test(
      'should create task when call createTask and show success toast',
      () async {
        // Arrange
        final dto = CreateTaskDto(
          title: 'Task 0',
          description: 'Description',
          code: 'TASK-000',
          status: StatusEnum.todo,
        );
        when(
          () => taskService.createTask(
            any(
              that: isA<CreateTaskDto>().having(
                (t) => t.code,
                'code',
                dto.code,
              ),
            ),
          ),
        ).thenAnswer(
          (_) async => TaskModel(
            id: '0',
            title: dto.title,
            description: dto.description,
            code: dto.code,
            status: dto.status,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        );

        // Act
        await taskStore.createTask(dto);

        // Assert
        verify(
          () => taskService.createTask(
            any(
              that: isA<CreateTaskDto>().having(
                (t) => t.code,
                'code',
                dto.code,
              ),
            ),
          ),
        ).called(1);
        verify(
          () => toastService.showSuccess('Tarea creada exitosamente'),
        ).called(1);

        expect(taskStore.state.tasks, isNotEmpty);
        expect(taskStore.state.tasks.length, 1);

        final createdTask = taskStore.state.tasks[0];
        expect(createdTask.id, '0');
        expect(createdTask.title, 'Task 0');
        expect(createdTask.description, 'Description');
        expect(createdTask.code, 'TASK-000');
        expect(createdTask.status, StatusEnum.todo);
        expect(createdTask.createdAt, isA<DateTime>());
        expect(createdTask.updatedAt, isA<DateTime>());
      },
    );

    test(
      'should not emit state and show error toast when createTask fails',
      () async {
        // Arrange
        final dto = CreateTaskDto(
          title: 'Task 0',
          description: 'Description',
          code: 'TASK-000',
          status: StatusEnum.todo,
        );
        when(
          () => taskService.createTask(
            any(
              that: isA<CreateTaskDto>().having(
                (t) => t.code,
                'code',
                dto.code,
              ),
            ),
          ),
        ).thenThrow(Exception('Error al crear la tarea'));

        // Act
        await taskStore.createTask(dto);

        // Assert
        verify(
          () => toastService.showError('Error al crear la tarea'),
        ).called(1);

        expect(taskStore.state.tasks, isEmpty);
      },
    );
  });
}
