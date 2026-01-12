// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TaskModelImpl _$$TaskModelImplFromJson(Map<String, dynamic> json) =>
    _$TaskModelImpl(
      id: json['id'] as String?,
      title: json['title'] as String,
      description: json['description'] as String,
      code: json['code'] as String,
      status:
          $enumDecodeNullable(_$StatusEnumEnumMap, json['status']) ??
          StatusEnum.todo,
      createdAt:
          json['crated_at'] == null
              ? null
              : DateTime.parse(json['crated_at'] as String),
      updatedAt:
          json['updated_at'] == null
              ? null
              : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$TaskModelImplToJson(_$TaskModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'code': instance.code,
      'status': _$StatusEnumEnumMap[instance.status]!,
      'crated_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

const _$StatusEnumEnumMap = {
  StatusEnum.todo: 'TODO',
  StatusEnum.inProgress: 'IN_PROGRESS',
  StatusEnum.done: 'DONE',
};
