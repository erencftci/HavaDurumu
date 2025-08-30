class HourlyWeather {
  final String temp;
  final String hour;
  final String condition;
  final String iconURL;

  const HourlyWeather({
    required this.temp,
    required this.hour,
    required this.condition,
    required this.iconURL,
  });

  factory HourlyWeather.fromMap(Map<String, dynamic> map) => HourlyWeather(
      temp: map['temp_c'].toString(),
      hour: map['time'].toString(),
      condition: map['condition']['text'],
      iconURL: map['condition']['icon']);
}
