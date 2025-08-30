import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '/application/weather_watcher/weather_watcher_bloc.dart';

import '../../injectable/injectable.dart';

@RoutePage()
class WeatherWrapper extends StatelessWidget implements AutoRouteWrapper {
  const WeatherWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return const AutoRouter();
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (ctx) =>
          getIt<WeatherWatcherBloc>()..add(const GetLocationWeather()),
      child: this,
    );
  }
}
