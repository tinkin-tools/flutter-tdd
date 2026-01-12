import 'package:json_annotation/json_annotation.dart';

/// Enum de estados de una tarea
@JsonEnum(valueField: 'value')
enum StatusEnum {
  @JsonValue('TODO')
  todo('TODO'),

  @JsonValue('IN_PROGRESS')
  inProgress('IN_PROGRESS'),

  @JsonValue('DONE')
  done('DONE');

  final String value;

  const StatusEnum(this.value);

  /// Obtiene el nombre legible del estado
  String get displayName {
    switch (this) {
      case StatusEnum.todo:
        return 'Por hacer';
      case StatusEnum.inProgress:
        return 'En progreso';
      case StatusEnum.done:
        return 'Completado';
    }
  }
}
