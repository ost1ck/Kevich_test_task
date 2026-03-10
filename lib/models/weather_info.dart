import 'package:flutter/material.dart';

class WeatherInfo {
  final String cityName;
  final double temperature;
  final double temperatureMin;
  final double temperatureMax;
  final String condition;
  final int humidity;
  final String? info_weather;
  final double lat;
  final double lon;
  final int timezone;

  WeatherInfo({
    required this.cityName,
    required this.temperature,
    required this.temperatureMin,
    required this.temperatureMax,
    required this.condition,
    required this.humidity,
    required this.info_weather,
    required this.lat,
    required this.lon,
    required this.timezone,
});

  factory WeatherInfo.fromJson(Map<String, dynamic> json) {
    final main = json['main'] ?? {};
    final coord = json['coord'] ?? {};
    final weather = (json['weather'] as List?)?.first ?? {};

    return WeatherInfo(
      cityName: json['name'] ?? 'Unknown',
      temperature: (main['temp'] ?? 0.0).toDouble(),
      temperatureMin: (main['temp_min'] ?? 0.0).toDouble(),
      temperatureMax: (main['temp_max'] ?? 0.0).toDouble(),
      condition: weather['main'] ?? '',
      info_weather: weather['description'] ?? '',
      humidity: (main['humidity'] ?? 0).toInt(),
      lat: (coord['lat'] ?? 0.0).toDouble(),
      lon: (coord['lon'] ?? 0.0).toDouble(),
      timezone: json['timezone'] ?? 0,
    );
  }
}