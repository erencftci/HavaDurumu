import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_homework/product/app_constant.dart';
import '/core/failure/http_failure.dart';
import '/domain/weather.dart';
import 'package:dio/dio.dart';

@injectable
class WeatherRepo {
  final _dio = Dio();

  Future<Either<HttpFailure, Weather>> get(String location) async {
    const forecastURL = 'Your Weather API URL';
    try {
      final response = await _dio.get(forecastURL,
          queryParameters: {'q': location, 'days': '3', 'lang': 'TR'},
          options: Options(headers: {
            'X-RapidAPI-Key':
                'Your RapidAPI Key',
            'X-RapidAPI-Host': 'Your RapidAPI Host'
          }));

      if (response.statusCode != 200) {
        return left(const HttpFailure(failure: 'Hata'));
      }

      return right(Weather.fromMap(response.data));
    } catch (e) {
      return left(const HttpFailure(failure: 'Unexpected'));
    }
  }

  Future<Either<HttpFailure, Unit>> setLocation(
      String currentLocation, String token) async {
    const userLocationURL =
        'http://${AppConstant.ipAddress}:3000/setUserCurrentLocation';
    try {
      final response = await _dio.post(userLocationURL,
          data: {'location': currentLocation, 'token': token});

      if (response.statusCode != 200) {
        return left(const HttpFailure(failure: 'Hata'));
      }

      return right(unit);
    } catch (e) {
      return left(const HttpFailure(failure: 'Unexpected'));
    }
  }

  Future<Either<HttpFailure, Unit>> setNotificationTimer(
      {required String notificationTime}) async {
    const setNotificationTimer =
        'http://${AppConstant.ipAddress}:3000/setNotificationTime';
    final pref = await SharedPreferences.getInstance();

    try {
      final response = await _dio.post(setNotificationTimer, data: {
        'notificationTime': notificationTime,
        'token': pref.getString('notificationToken')
      });

      if (response.statusCode != 200) {
        return left(const HttpFailure(failure: 'Hata'));
      }

      return right(unit);
    } catch (e) {
      return left(const HttpFailure(failure: 'Server Error'));
    }
  }
}
