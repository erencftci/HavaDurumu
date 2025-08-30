import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@injectable
class TurkeyProvincesRepo {
  static const _provinceURL = "https://turkiyeapi.dev/api/v1/provinces";
  final _dio = Dio();

  Future<List<String>> getProvinces() async {
    try {
      final response = await _dio.get(_provinceURL);

      if (response.statusCode != 200) {
        return [];
      }

      return (response.data['data'] as List<dynamic>)
          .map((map) => map['name'] as String)
          .toList();
    } catch (e) {
      return [];
    }
  }
}
