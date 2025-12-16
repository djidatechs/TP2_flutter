import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

/// Service class for handling weather data retrieval from OpenWeatherMap API
class WeatherService {
  static const String apiKey = '86b64312ca4b3b6d2876cdc17daa6883';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';

  /// Fetches weather data for a given city including current conditions and forecast
  /// [city]: The city name to get weather for
  /// Returns: WeatherModel containing current weather and forecast data
  Future<WeatherModel> fetchWeather(String city) async {
    // Construct API URL with parameters
    final url = Uri.parse('$baseUrl/forecast?q=$city&appid=$apiKey&units=metric&lang=en');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final List<dynamic> weatherList = json['list'];

      // Extract current weather data (first item in the list)
      final currentData = weatherList[0];
      final cityName = json['city']['name'];

      // Build forecast list (next 4 time periods)
      List<WeatherModel> forecast = [];
      for (var i = 1; i <= 4; i++) {
        if (i < weatherList.length) {
          forecast.add(WeatherModel.fromJson(weatherList[i]));
        }
      }

      // Return complete weather model with current and forecast data
      return WeatherModel(
        cityName: cityName,
        temperature: (currentData['main']['temp'] as num).toDouble(),
        description: currentData['weather'][0]['description'],
        icon: currentData['weather'][0]['icon'],
        humidity: currentData['main']['humidity'],
        windSpeed: (currentData['wind']['speed'] as num).toDouble(),
        date: DateTime.fromMillisecondsSinceEpoch(currentData['dt'] * 1000),
        forecast: forecast,
      );
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}