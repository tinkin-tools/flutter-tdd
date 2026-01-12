import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/core/core.dart';
import 'package:mobile_app/data/data.dart';
import 'package:mobile_app/presentation/bottom_sheets/save_task_bottom_sheet.dart';
import 'package:mobile_app/presentation/bottom_sheets/task_description_bottom_sheet.dart';
import 'package:mobile_app/presentation/widgets/save_task_button_widget.dart';
import 'package:mobile_app/presentation/widgets/task_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final TaskStore _taskStore;

  @override
  void initState() {
    super.initState();
    _taskStore = getIt<TaskStore>();
    _taskStore.fetchTasks();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Tareas'),
        backgroundColor: theme.colorScheme.inversePrimary,
      ),
      floatingActionButton: SaveTaskButtonWidget(
        onPressed: _showSaveTaskBottomSheet,
      ),
      body: BlocBuilder<TaskStore, TaskState>(
        bloc: _taskStore,
        builder: (context, state) {
          if (state.tasks.isEmpty) {
            return const Center(child: Text('No hay tareas'));
          }

          final groupedTasks = _groupTasksByStatus(state.tasks);

          return RefreshIndicator(
            onRefresh: () => _taskStore.fetchTasks(),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: StatusEnum.values.length,
              itemBuilder: (context, index) {
                final status = StatusEnum.values[index];
                final tasks = groupedTasks[status] ?? [];

                if (tasks.isEmpty) return const SizedBox.shrink();

                return _TaskGroup(
                  status: status,
                  tasks: tasks,
                  onTaskTap: _showTaskDescriptionBottomSheet,
                );
              },
            ),
          );
        },
      ),
    );
  }

  Map<StatusEnum, List<TaskModel>> _groupTasksByStatus(List<TaskModel> tasks) {
    final grouped = <StatusEnum, List<TaskModel>>{};
    for (final task in tasks) {
      grouped.putIfAbsent(task.status, () => []).add(task);
    }
    return grouped;
  }

  void _showTaskDescriptionBottomSheet(TaskModel task) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return const TaskDescriptionBottomSheet();
      },
    );
  }

  void _showSaveTaskBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return const SaveTaskBottomSheet();
      },
    );
  }
}

class _TaskGroup extends StatelessWidget {
  final StatusEnum status;
  final List<TaskModel> tasks;
  final void Function(TaskModel) onTaskTap;

  const _TaskGroup({
    required this.status,
    required this.tasks,
    required this.onTaskTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            status.displayName,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        ...tasks.map(
          (task) => TaskCardWidget(task: task, onTap: () => onTaskTap(task)),
        ),
      ],
    );
  }
}
