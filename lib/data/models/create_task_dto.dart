import 'package:freezed_annotation/freezed_annotation.dart';

import 'status_enum.dart';

part 'create_task_dto.freezed.dart';
part 'create_task_dto.g.dart';

@freezed
class CreateTaskDto with _$CreateTaskDto {
  const factory CreateTaskDto({
    required String title,
    required String description,
    required String code,
    @Default(StatusEnum.todo) StatusEnum status,
  }) = _CreateTaskDto;

  factory CreateTaskDto.fromJson(Map<String, dynamic> json) =>
      _$CreateTaskDtoFromJson(json);
}
