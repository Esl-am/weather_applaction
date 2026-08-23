import 'package:dio/dio.dart';
import 'package:weather_applaction/models/weather_model.dart';

class WeatherService {
  final Dio dio;
  WeatherService(this.dio);

  final String baseUrl = 'https://api.weatherapi.com/v1';
  final String apiKey = 'f425047894074162a2b194824262208';

  Future<WeatherModel> getCurrentweather({required String cityName}) async {
    try {
      Response response = await dio.get(
        '$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=1',
      );
      WeatherModel weatherModel = WeatherModel.fromjson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      final String errMessage =
          e.response?.data['error']['message'] ??
          'oops there was an error, try again';
      throw Exception(errMessage);
    } catch (e) {
      throw Exception('oops there was an error, try again');
    }
  }
}
