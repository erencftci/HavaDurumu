import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/core/page_statu/page_statu.dart';
import '/infrastructure/weather_repo.dart';

import '../../domain/weather.dart';
import '../../injectable/injectable.dart';

part 'weather_watcher_event.dart';
part 'weather_watcher_state.dart';

@injectable
class WeatherWatcherBloc
    extends Bloc<WeatherWatcherEvent, WeatherWatcherState> {
  WeatherWatcherBloc() : super(WeatherWatcherState.initial()) {
    on<FetchWeather>((event, emit) => _fetchWeather(event, emit));
    on<AddWeather>((event, emit) => _addWeather(event, emit));
    on<GetLocationWeather>((event, emit) => _getLocationWeather(event, emit));
    on<RemoveWeather>((event, emit) => _removeWeather(event, emit));
    on<SetNotificationTimer>(
        (event, emit) => _setNotificationTimer(event, emit));
  }

  void _fetchWeather(
      FetchWeather event, Emitter<WeatherWatcherState> emit) async {
    emit(state.copyWith(pageStatu: const PageLoadingStatu()));

    final either = await getIt<WeatherRepo>().get(event.location);

    either.fold(
        (failure) =>
            emit(state.copyWith(pageStatu: const PageLoadingFailedStatu())),
        (weather) => emit(state.copyWith(
            pageStatu: const PageLoadedSuccessfully(), weathers: weather)));
  }

  void _addWeather(AddWeather event, Emitter<WeatherWatcherState> emit) async {
    emit(state.copyWith(isUpdated: false));
    final pref = await SharedPreferences.getInstance();

    if (pref.getStringList('saveLocations') == null) {
      pref.setStringList('saveLocations', [event.location]);
      emit(state.copyWith(isUpdated: true));
      return;
    }

    List<String> preLocations = pref.getStringList('saveLocations')!;

    bool isUpdated = await pref.setStringList(
        'saveLocations', List.of(preLocations)..add(event.location));

    emit(state.copyWith(isUpdated: true));
  }

  void _getLocationWeather(
      GetLocationWeather event, Emitter<WeatherWatcherState> emit) async {
    emit(state.copyWith(pageStatu: const PageLoadingStatu()));
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    List<Placemark> place =
        await placemarkFromCoordinates(position.latitude, position.longitude);
    final pref = await SharedPreferences.getInstance();

    getIt<WeatherRepo>().setLocation(place[0].administrativeArea!,
        pref.getString('notificationToken') ?? "");

    debugPrint(place[0].toString());

    final either = await getIt<WeatherRepo>().get(place[0].administrativeArea!);

    either.fold(
        (l) => emit(state.copyWith(pageStatu: const PageLoadingFailedStatu())),
        (weather) => emit(state.copyWith(
            weathers: weather, pageStatu: const PageLoadedSuccessfully())));
  }

  void _removeWeather(
      RemoveWeather event, Emitter<WeatherWatcherState> emit) async {
    emit(state.copyWith(isUpdated: false));
    final pref = await SharedPreferences.getInstance();

    List<String> preLocations = pref.getStringList('saveLocations')!;

    bool isUpdated = await pref.setStringList(
        'saveLocations', List.of(preLocations)..remove(event.location));

    emit(state.copyWith(isUpdated: true));
  }

  void _setNotificationTimer(
      SetNotificationTimer event, Emitter<WeatherWatcherState> emit) async {
    final either = await getIt<WeatherRepo>()
        .setNotificationTimer(notificationTime: event.alarmTime);

    emit(state.copyWith(
      isNotificationTimerChanged: either.isRight(),
    ));
  }
}
