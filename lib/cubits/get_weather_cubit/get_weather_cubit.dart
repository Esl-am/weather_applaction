import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_applaction/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_applaction/models/weather_model.dart';
import 'package:weather_applaction/services/weather_services.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit() : super(WeatherInitialState());

  WeatherModel? weatherModel;

  Future<void> getWeather({required String cityName}) async {
    try {
      weatherModel = await WeatherService(Dio()).getCurrentweather(
        cityName: cityName,
      );
      emit(WeatherLoadedState(weatherModel!));
    } catch (e) {
      emit(WeatherFailureState(e.toString().replaceFirst('Exception: ', '')));
    }
  }
}
