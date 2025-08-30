import '/domain/day_weather.dart';
import '/domain/hourly_weather.dart';

class Weather {
  final String region;
  final String country;
  final String temp;
  final String wind;
  final String pressure;
  final String humidity;
  final String icon;
  final String condition;
  final List<HourlyWeather> hourlyWeathers;
  final List<DailyWeather> dailyWeathers;

  const Weather(
      {required this.region,
      required this.country,
      required this.condition,
      required this.temp,
      required this.dailyWeathers,
      required this.wind,
      required this.hourlyWeathers,
      required this.pressure,
      required this.humidity,
      required this.icon});

  factory Weather.fromMap(Map<String, dynamic> map) => Weather(
      region: map['location']['name'],
      country: map['location']['country'],
      condition: map['current']['condition']['text'],
      temp: map['current']['temp_c'].toString(),
      wind: map['current']['wind_kph'].toString(),
      icon: map['current']['condition']['icon'].toString(),
      pressure: map['current']['pressure_mb'].toString(),
      humidity: map['current']['humidity'].toString(),
      dailyWeathers: (map['forecast']['forecastday'] as List<dynamic>)
          .map((map) => DailyWeather.fromMap(map))
          .toList(),
      hourlyWeathers:
          (map['forecast']['forecastday'][0]['hour'] as List<dynamic>)
              .map((map) => HourlyWeather.fromMap(map))
              .toList());
}
