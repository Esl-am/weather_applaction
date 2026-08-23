import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_applaction/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_applaction/cubits/get_weather_cubit/get_weather_states.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search a City'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: TextField(
            enabled: !isLoading,
            onSubmitted: (value) async {
              final cityName = value.trim();
              if (cityName.isEmpty) return;

              setState(() {
                isLoading = true;
              });

              await BlocProvider.of<GetWeatherCubit>(
                context,
              ).getWeather(cityName: cityName);

              if (!mounted) return;

              setState(() {
                isLoading = false;
              });

              final state = BlocProvider.of<GetWeatherCubit>(context).state;
              if (state is WeatherLoadedState) {
                Navigator.of(context).pop();
              } else if (state is WeatherFailureState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.errMessage)),
                );
              }
            },
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 32,
              ),
              labelText: 'search',
              suffixIcon: isLoading
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : const Icon(Icons.search),
              hintText: 'Enter city name',
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue, width: 2),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
