// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;

import '../application/weather_watcher/weather_watcher_bloc.dart' as _i3;
import '../infrastructure/turkey_province_repo.dart' as _i5;
import '../infrastructure/weather_repo.dart' as _i4;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i1.GetIt init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i3.WeatherWatcherBloc>(() => _i3.WeatherWatcherBloc());
    gh.factory<_i4.WeatherRepo>(() => _i4.WeatherRepo());
    gh.factory<_i5.TurkeyProvincesRepo>(() => _i5.TurkeyProvincesRepo());
    return this;
  }
}
