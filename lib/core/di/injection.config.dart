// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mobile_app/core/core.dart' as _i72;
import 'package:mobile_app/data/api/api_module.dart' as _i742;
import 'package:mobile_app/data/api/task_service.dart' as _i697;
import 'package:mobile_app/data/data.dart' as _i1;
import 'package:mobile_app/data/stores/tasks/task_store.dart' as _i140;
import 'package:mobile_app/presentation/services/toast_service_impl.dart'
    as _i451;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final apiModule = _$ApiModule();
    gh.lazySingleton<_i697.TaskService>(() => apiModule.taskService());
    gh.lazySingleton<_i72.ToastService>(() => _i451.ToastServiceImpl());
    gh.factory<_i140.TaskStore>(
      () => _i140.TaskStore(gh<_i1.TaskService>(), gh<_i72.ToastService>()),
    );
    return this;
  }
}

class _$ApiModule extends _i742.ApiModule {}
