// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'weather_watcher_bloc.dart';

class WeatherWatcherState extends Equatable {
  final PageStatu pageStatu;
  final Weather weathers;
  final bool isUpdated;
  final bool isNotificationTimerChanged;
  const WeatherWatcherState(
      {required this.pageStatu,
      required this.weathers,
      required this.isNotificationTimerChanged,
      required this.isUpdated});

  factory WeatherWatcherState.initial() => const WeatherWatcherState(
      pageStatu: PageInitialStatu(),
      isUpdated: false,
      isNotificationTimerChanged: false,
      weathers: Weather(
          condition: '',
          country: '',
          region: '',
          temp: '',
          wind: '',
          dailyWeathers: [],
          hourlyWeathers: [],
          pressure: '',
          humidity: '',
          icon: ''));

  @override
  List<Object> get props =>
      [pageStatu, weathers, isNotificationTimerChanged, isUpdated];

  WeatherWatcherState copyWith(
      {PageStatu? pageStatu,
      Weather? weathers,
      bool? isUpdated,
      bool? isNotificationTimerChanged}) {
    return WeatherWatcherState(
      isNotificationTimerChanged:
          isNotificationTimerChanged ?? this.isNotificationTimerChanged,
      pageStatu: pageStatu ?? this.pageStatu,
      isUpdated: isUpdated ?? this.isUpdated,
      weathers: weathers ?? this.weathers,
    );
  }
}
