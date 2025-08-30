// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i6;
import 'package:flutter/material.dart' as _i7;
import 'package:weather_homework/presentation/search_weather/search_weather.dart'
    as _i1;
import 'package:weather_homework/presentation/weather/weather_detail.dart'
    as _i2;
import 'package:weather_homework/presentation/weather/weather_page.dart' as _i4;
import 'package:weather_homework/presentation/weather/weather_wrapper.dart'
    as _i5;
import 'package:weather_homework/presentation/weather_option/weather_options_page.dart'
    as _i3;

abstract class $AppRouter extends _i6.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i6.PageFactory> pagesMap = {
    SearchWeatherRoute.name: (routeData) {
      return _i6.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i1.SearchWeatherPage(),
      );
    },
    WeatherDetailRoute.name: (routeData) {
      final args = routeData.argsAs<WeatherDetailRouteArgs>();
      return _i6.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i2.WeatherDetailPage(
          location: args.location,
          key: args.key,
        ),
      );
    },
    WeatherOptionsRoute.name: (routeData) {
      return _i6.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i3.WeatherOptionsPage(),
      );
    },
    WeatherRoute.name: (routeData) {
      return _i6.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i4.WeatherPage(),
      );
    },
    WeatherWrapper.name: (routeData) {
      return _i6.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i6.WrappedRoute(child: const _i5.WeatherWrapper()),
      );
    },
  };
}

/// generated route for
/// [_i1.SearchWeatherPage]
class SearchWeatherRoute extends _i6.PageRouteInfo<void> {
  const SearchWeatherRoute({List<_i6.PageRouteInfo>? children})
      : super(
          SearchWeatherRoute.name,
          initialChildren: children,
        );

  static const String name = 'SearchWeatherRoute';

  static const _i6.PageInfo<void> page = _i6.PageInfo<void>(name);
}

/// generated route for
/// [_i2.WeatherDetailPage]
class WeatherDetailRoute extends _i6.PageRouteInfo<WeatherDetailRouteArgs> {
  WeatherDetailRoute({
    required String location,
    _i7.Key? key,
    List<_i6.PageRouteInfo>? children,
  }) : super(
          WeatherDetailRoute.name,
          args: WeatherDetailRouteArgs(
            location: location,
            key: key,
          ),
          initialChildren: children,
        );

  static const String name = 'WeatherDetailRoute';

  static const _i6.PageInfo<WeatherDetailRouteArgs> page =
      _i6.PageInfo<WeatherDetailRouteArgs>(name);
}

class WeatherDetailRouteArgs {
  const WeatherDetailRouteArgs({
    required this.location,
    this.key,
  });

  final String location;

  final _i7.Key? key;

  @override
  String toString() {
    return 'WeatherDetailRouteArgs{location: $location, key: $key}';
  }
}

/// generated route for
/// [_i3.WeatherOptionsPage]
class WeatherOptionsRoute extends _i6.PageRouteInfo<void> {
  const WeatherOptionsRoute({List<_i6.PageRouteInfo>? children})
      : super(
          WeatherOptionsRoute.name,
          initialChildren: children,
        );

  static const String name = 'WeatherOptionsRoute';

  static const _i6.PageInfo<void> page = _i6.PageInfo<void>(name);
}

/// generated route for
/// [_i4.WeatherPage]
class WeatherRoute extends _i6.PageRouteInfo<void> {
  const WeatherRoute({List<_i6.PageRouteInfo>? children})
      : super(
          WeatherRoute.name,
          initialChildren: children,
        );

  static const String name = 'WeatherRoute';

  static const _i6.PageInfo<void> page = _i6.PageInfo<void>(name);
}

/// generated route for
/// [_i5.WeatherWrapper]
class WeatherWrapper extends _i6.PageRouteInfo<void> {
  const WeatherWrapper({List<_i6.PageRouteInfo>? children})
      : super(
          WeatherWrapper.name,
          initialChildren: children,
        );

  static const String name = 'WeatherWrapper';

  static const _i6.PageInfo<void> page = _i6.PageInfo<void>(name);
}
