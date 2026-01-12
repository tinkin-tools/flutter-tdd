import 'package:injectable/injectable.dart';

import 'task_service.dart';

@module
abstract class ApiModule {
  @lazySingleton
  TaskService taskService() => TaskService();
}
