class DailyWeather {
  final String day;
  final String maxTemp;
  final String minTemp;
  final String condition;
  final String iconURL;

  const DailyWeather({
    required this.day,
    required this.maxTemp,
    required this.minTemp,
    required this.condition,
    required this.iconURL,
  });

  factory DailyWeather.fromMap(Map<String, dynamic> map) => DailyWeather(
      maxTemp: map['day']['maxtemp_c'].toString(),
      minTemp: map['day']['mintemp_c'].toString(),
      day: map['date'].toString(),
      condition: map['day']['condition']['text'],
      iconURL: map['day']['condition']['icon']);
}
