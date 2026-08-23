import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_applaction/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_applaction/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_applaction/page/search_view.dart';
import 'package:weather_applaction/widgets/no_weather_body.dart';
import 'package:weather_applaction/widgets/weather_info_body.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return const SearchView();
                  },
                ),
              );
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: BlocBuilder<GetWeatherCubit, WeatherState>(
        builder: (context, state) {
          if (state is WeatherLoadedState) {
            return WeatherInfoBody(weather: state.weatherModel);
          } else if (state is WeatherFailureState) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  state.errMessage,
                  style: const TextStyle(fontSize: 22),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          } else {
            return const NoWeatherBody();
          }
        },
      ),
    );
  }
}
