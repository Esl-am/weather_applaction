import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_applaction/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_applaction/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_applaction/page/home_page.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: const WeatherAppView(),
    );
  }
}

class WeatherAppView extends StatelessWidget {
  const WeatherAppView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
      builder: (context, child) {
        return BlocBuilder<GetWeatherCubit, WeatherState>(
          builder: (context, state) {
            final condition = context
                .read<GetWeatherCubit>()
                .weatherModel
                ?.weatherCondition;
            return Theme(
              data: ThemeData(
                appBarTheme: AppBarTheme(
                  backgroundColor: getThemeColor(condition),
                  foregroundColor: Colors.white,
                  iconTheme: const IconThemeData(color: Colors.white),
                ),
              ),
              child: child!,
            );
          },
        );
      },
    );
  }
}

MaterialColor getThemeColor(String? condition) {
  if (condition == null) {
    return Colors.blue;
  }
  switch (condition.toLowerCase()) {
    case 'sunny':
    case 'clear':
      return Colors.orange;
    case 'partly cloudy':
    case 'cloudy':
    case 'overcast':
    case 'mist':
    case 'fog':
      return Colors.blueGrey;
    case 'patchy rain possible':
    case 'patchy rain nearby':
    case 'light rain':
    case 'moderate rain':
    case 'heavy rain':
    case 'moderate rain at times':
    case 'thundery outbreaks possible':
      return Colors.blue;
    case 'snow':
    case 'light snow':
    case 'patchy snow possible':
    case 'blizzard':
      return Colors.cyan;
    default:
      return Colors.blue;
  }
}
