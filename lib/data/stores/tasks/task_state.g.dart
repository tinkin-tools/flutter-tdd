// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TaskStateImpl _$$TaskStateImplFromJson(Map<String, dynamic> json) =>
    _$TaskStateImpl(
      statuses:
          (json['statuses'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$StatusEnumEnumMap, e))
              .toList() ??
          const [],
      tasks:
          (json['tasks'] as List<dynamic>?)
              ?.map((e) => TaskModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$TaskStateImplToJson(
  _$TaskStateImpl instance,
) => <String, dynamic>{
  'statuses': instance.statuses.map((e) => _$StatusEnumEnumMap[e]!).toList(),
  'tasks': instance.tasks,
};

const _$StatusEnumEnumMap = {
  StatusEnum.todo: 'TODO',
  StatusEnum.inProgress: 'IN_PROGRESS',
  StatusEnum.done: 'DONE',
};
