import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mobile_app/data/data.dart';

part 'task_state.freezed.dart';
part 'task_state.g.dart';

@freezed
class TaskState with _$TaskState {
  const factory TaskState({
    @Default([]) List<StatusEnum> statuses,
    @Default([]) List<TaskModel> tasks,
  }) = _TaskState;

  factory TaskState.empty() => const TaskState();

  factory TaskState.fromJson(Map<String, dynamic> json) =>
      _$TaskStateFromJson(json);
}
