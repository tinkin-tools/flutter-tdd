import 'package:freezed_annotation/freezed_annotation.dart';

import 'status_enum.dart';

part 'update_task_dto.freezed.dart';
part 'update_task_dto.g.dart';

@freezed
class UpdateTaskDto with _$UpdateTaskDto {
  const factory UpdateTaskDto({
    required String id,
    String? title,
    String? description,
    StatusEnum? status,
  }) = _UpdateTaskDto;

  factory UpdateTaskDto.fromJson(Map<String, dynamic> json) =>
      _$UpdateTaskDtoFromJson(json);
}
