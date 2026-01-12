import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/core.dart';
import 'package:mobile_app/data/data.dart';
import 'package:mobile_app/presentation/bottom_sheets/save_task_bottom_sheet.dart';
import 'package:mobile_app/presentation/screens/home_screen.dart';
import 'package:mobile_app/presentation/widgets/task_card_widget.dart';
import 'package:mocktail/mocktail.dart';

class MockTaskStore extends Mock implements TaskStore {}

void main() {
  late MockTaskStore mockTaskStore;

  setUp(() {
    mockTaskStore = MockTaskStore();

    if (getIt.isRegistered<TaskStore>()) {
      getIt.unregister<TaskStore>();
    }
    getIt.registerFactory<TaskStore>(() => mockTaskStore);

    // Default Arrange
    when(() => mockTaskStore.fetchTasks()).thenAnswer((_) async {});
    when(() => mockTaskStore.state).thenReturn(TaskState.empty());
    when(
      () => mockTaskStore.stream,
    ).thenAnswer((_) => Stream.value(TaskState.empty()));
  });

  tearDown(() {
    if (getIt.isRegistered<TaskStore>()) {
      getIt.unregister<TaskStore>();
    }
  });

  Widget createTestWidget() {
    return MaterialApp(
      home: BlocProvider<TaskStore>.value(
        value: mockTaskStore,
        child: const HomeScreen(),
      ),
    );
  }

  group('HomeScreen', () {
    testWidgets('should display app bar with correct title', (
      WidgetTester tester,
    ) async {
      // Act
      await tester.pumpWidget(createTestWidget());

      // Assert
      expect(find.text('Mis Tareas'), findsOneWidget);
    });

    testWidgets('should call fetchTasks when widget is initialized', (
      WidgetTester tester,
    ) async {
      // Act
      await tester.pumpWidget(createTestWidget());

      // Assert
      verify(() => mockTaskStore.fetchTasks()).called(1);
    });

    testWidgets('should display empty message when there are no tasks', (
      WidgetTester tester,
    ) async {
      // Act
      await tester.pumpWidget(createTestWidget());
      await tester.pump();

      // Assert
      expect(find.text('No hay tareas'), findsOneWidget);
    });

    testWidgets('should display tasks grouped by status', (
      WidgetTester tester,
    ) async {
      // Arrange
      final tasks = [
        TaskModel(
          id: '1',
          title: 'Task TODO',
          description: 'Description 1',
          code: 'TASK-001',
          status: StatusEnum.todo,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        TaskModel(
          id: '2',
          title: 'Task In Progress',
          description: 'Description 2',
          code: 'TASK-002',
          status: StatusEnum.inProgress,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        TaskModel(
          id: '3',
          title: 'Task Done',
          description: 'Description 3',
          code: 'TASK-003',
          status: StatusEnum.done,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ];

      final stateWithTasks = TaskState(tasks: tasks);

      when(() => mockTaskStore.state).thenReturn(stateWithTasks);
      when(
        () => mockTaskStore.stream,
      ).thenAnswer((_) => Stream.value(stateWithTasks));

      // Act
      await tester.pumpWidget(createTestWidget());
      await tester.pump();

      // Assert
      expect(find.text('Por hacer'), findsAtLeastNWidgets(1));
      expect(find.text('En progreso'), findsAtLeastNWidgets(1));
      expect(find.text('Completado'), findsAtLeastNWidgets(1));

      expect(find.text('Task TODO'), findsOneWidget);
      expect(find.text('Task In Progress'), findsOneWidget);
      expect(find.text('Task Done'), findsOneWidget);

      expect(find.byType(TaskCardWidget), findsNWidgets(3));
    });

    testWidgets('should show SaveTaskBottomSheet when FAB is tapped', (
      WidgetTester tester,
    ) async {
      // Act
      await tester.pumpWidget(createTestWidget());
      await tester.pump();

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(SaveTaskBottomSheet), findsOneWidget);
    });
  });
}
