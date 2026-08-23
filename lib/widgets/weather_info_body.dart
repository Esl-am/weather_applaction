import 'package:flutter/material.dart';
import 'package:weather_applaction/main.dart';
import 'package:weather_applaction/models/weather_model.dart';

class WeatherInfoBody extends StatelessWidget {
  const WeatherInfoBody({super.key, required this.weather});

  final WeatherModel weather;

  @override
  Widget build(BuildContext context) {
    final themeColor = getThemeColor(weather.weatherCondition);

    return Container(
      key: ValueKey(weather.cityName),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [themeColor, themeColor[300]!, Colors.white],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            weather.cityName,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
          ),
          Text(
            'updated at ${weather.date}',
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              WeatherConditionImage(imageUrl: weather.image),
              Text(
                '${weather.temp.round()}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                ),
              ),
              Column(
                children: [
                  Text('Maxtemp: ${weather.maxTemp.round()}'),
                  Text('Mintemp: ${weather.minTemp.round()}'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            weather.weatherCondition,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class WeatherConditionImage extends StatelessWidget {
  const WeatherConditionImage({super.key, required this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null) {
      return const Icon(Icons.wb_cloudy, size: 80);
    }

    return Image.network(
      imageUrl!,
      height: 80,
      width: 80,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return const Icon(Icons.wb_cloudy, size: 80);
      },
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const SizedBox(
          height: 80,
          width: 80,
          child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      },
    );
  }
}
