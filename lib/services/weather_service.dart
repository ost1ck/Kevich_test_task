import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/models/forecast_day.dart';
import 'package:weather_app/models/weather_info.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class WeatherService {
  String get _apiKey => dotenv.get('OPENWEATHER_API_KEY', fallback: '');
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<WeatherInfo> currentWeather(double lat, double lon) async {
    final url = '$_baseUrl?lat=$lat&lon=$lon&appid=$_apiKey&units=metric';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return WeatherInfo.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Error ${response.statusCode}');
    }
  }

  Future<List<String>> fetchCitySuggestions(String query) async {
    if (query.isEmpty) return [];
    final url = 'http://api.openweathermap.org/geo/1.0/direct?q=$query&limit=5&appid=$_apiKey';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((item) => "${item['name']}, ${item['country']}").toList();
      }
    } catch (e) {
      print("Geocoding Error: $e");
    }
    return [];
  }

  Future<WeatherInfo> fetchWeatherByCity(String cityName) async {
    final url = '$_baseUrl?q=$cityName&appid=$_apiKey&units=metric';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return WeatherInfo.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('City not found');
    }
  }

  Future<List<ForecastDay>> fetch16DayForecast(double lat, double lon) async {
    final url = 'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&daily=temperature_2m_max,relative_humidity_2m_max,weathercode&timezone=auto&forecast_days=16';

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final int utcOffset = data['utc_offset_seconds'] ?? 0;

      final cityTime = DateTime.now().toUtc().add(Duration(seconds: utcOffset));
      final String cityTodayStr = "${cityTime.year}-${cityTime.month.toString().padLeft(2, '0')}-${cityTime.day.toString().padLeft(2, '0')}";

      final daily = data['daily'];
      List<ForecastDay> forecast = [];

      final List<String> days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

      for (int i = 0; i < (daily['time'] as List).length; i++) {
        final String forecastDateStr = daily['time'][i];
        DateTime date = DateTime.parse(forecastDateStr);

        String dayName;

        if (i == 0) {
          dayName = "Today";
        } else {
          dayName = days[date.weekday - 1];
        }

        forecast.add(ForecastDay(
          day: dayName,
          temp: (daily['temperature_2m_max'][i] ?? 0.0).toDouble(),
          humidity: (daily['relative_humidity_2m_max'][i] ?? 0).toInt(),
          condition: _mapWeatherCode(daily['weathercode'][i] ?? 0),
        ));
      }
      return forecast;
    }
    throw Exception('Open-Meteo fail');
  }

  String _mapWeatherCode(int code) {
    if (code == 0) return 'Clear';
    if (code >= 1 && code <= 3) return 'Clouds';
    if (code >= 51 && code <= 67) return 'Rain';
    if (code >= 71 && code <= 77) return 'Snow';
    return 'Clouds';
  }
}