import 'package:freezed_annotation/freezed_annotation.dart';

import 'status_enum.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

@freezed
class TaskModel with _$TaskModel {
  const factory TaskModel({
    String? id,
    required String title,
    required String description,
    required String code,
    @Default(StatusEnum.todo) StatusEnum status,
    @JsonKey(name: 'crated_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(json);
}
