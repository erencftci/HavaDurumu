part of 'weather_watcher_bloc.dart';

sealed class WeatherWatcherEvent extends Equatable {
  const WeatherWatcherEvent();

  @override
  List<Object> get props => [];
}

class GetLocationWeather extends WeatherWatcherEvent {
  const GetLocationWeather();
}

class FetchWeather extends WeatherWatcherEvent {
  final String location;
  const FetchWeather({required this.location});
}

class AddWeather extends WeatherWatcherEvent {
  final String location;
  const AddWeather({required this.location});
}

class RemoveWeather extends WeatherWatcherEvent {
  final String location;
  const RemoveWeather({required this.location});
}

class SetNotificationTimer extends WeatherWatcherEvent {
  final String alarmTime;
  const SetNotificationTimer({required this.alarmTime});
}
