/// Data model representing weather information
class WeatherModel {
  final String cityName;
  final double temperature;
  final String description;
  final String icon;
  final int humidity;
  final double windSpeed;
  final DateTime date;
  final List<WeatherModel> forecast;

  /// Constructor for WeatherModel
  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
    required this.date,
    this.forecast = const [], // Default empty list for forecast
  });

  /// Factory constructor to create WeatherModel from JSON data
  /// [json]: Map containing weather data from API
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    // Handle current weather data (contains 'main' but no 'list')
    if (json.containsKey('main') && !json.containsKey('list')) {
      return WeatherModel(
        cityName: json['name'] ?? '',
        temperature: (json['main']['temp'] as num).toDouble(),
        description: json['weather'][0]['description'],
        icon: json['weather'][0]['icon'],
        humidity: json['main']['humidity'],
        windSpeed: (json['wind']['speed'] as num).toDouble(),
        date: DateTime.fromMillisecondsSinceEpoch(json['dt'] * 1000),
      );
    }

    // Handle forecast data (individual forecast items)
    return WeatherModel(
      cityName: '', // Forecast items don't have city name
      temperature: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'],
      icon: json['weather'][0]['icon'],
      humidity: json['main']['humidity'],
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      date: DateTime.fromMillisecondsSinceEpoch(json['dt'] * 1000),
    );
  }
}