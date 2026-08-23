class WeatherModel {
  final String cityName;
  final String date;
  final String? image;
  final double temp;
  final double maxTemp;
  final double minTemp;
  final double avrage;
  final String weatherCondition;

  WeatherModel({
    required this.cityName,
    required this.date,
    this.image,
    required this.temp,
    required this.maxTemp,
    required this.minTemp,
    required this.avrage,
    required this.weatherCondition,
  });

  factory WeatherModel.fromjson(json) {
    final day = json['forecast']['forecastday'][0]['day'];
    final icon = json['current']['condition']['icon'] as String?;

    return WeatherModel(
      image: _httpsImage(icon),
      cityName: json['location']['name'],
      date: json['current']['last_updated'],
      temp: (json['current']['temp_c'] as num).toDouble(),
      maxTemp: (day['maxtemp_c'] as num).toDouble(),
      minTemp: (day['mintemp_c'] as num).toDouble(),
      avrage: (day['avgtemp_c'] as num).toDouble(),
      weatherCondition: day['condition']['text'],
    );
  }

  static String? _httpsImage(String? icon) {
    if (icon == null || icon.isEmpty) return null;
    var url = icon.startsWith('http') ? icon : 'https:$icon';
    return url.replaceFirst('64x64', '128x128');
  }
}
