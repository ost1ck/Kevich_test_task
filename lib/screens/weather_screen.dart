import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:weather_app/models/forecast_day.dart';
import 'package:weather_app/utils/app_designs.dart';
import 'package:weather_app/widgets/city_search.dart';
import 'package:weather_app/models/weather_info.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/services/location_service.dart';


class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {

  WeatherInfo? _weather;
  List<ForecastDay> _forecast = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState(){
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    try {
      setState(() => _isLoading = true);
      final position = await LocationService().getLocation().timeout(
        const Duration(seconds: 5),
      );

      debugPrint("Current Position: $position. Falling back to default city.");


      final weather = await WeatherService().currentWeather(position.latitude, position.longitude);
      final forecast = await WeatherService().fetch16DayForecast(position.latitude, position.longitude);

      setState(() {
        _weather = weather;
        _forecast = forecast;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint("GPS Error/Timeout: $e. Falling back to default city.");

      _updateWeatherByCity("Lviv");
    }
  }

  void _updateWeatherByCity(String selection) async {
    FocusScope.of(context).unfocus();

    final cityName = selection.split(',')[0].trim();

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final weather = await WeatherService().fetchWeatherByCity(cityName);
      final forecast = await WeatherService().fetch16DayForecast(weather.lat, weather.lon);

      setState(() {
        _weather = weather;
        _forecast = forecast;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = "City $cityName not found";
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    IconData _getWeatherIcon(String condition) {
      switch (condition.toLowerCase()) {
        case 'clear':
          return Icons.wb_sunny;
        case 'clouds':
          return Icons.wb_cloudy;
        case 'rain':
          return FontAwesomeIcons.cloudShowersHeavy;
        case 'drizzle':
          return Icons.cloudy_snowing;
        case 'thunderstorm':
          return Icons.beach_access;
        case 'snow':
          return Icons.ac_unit;
        default:
          return Icons.cloud;
      }
    }

    Color _getWeatherColor(String condition) {
      switch (condition.toLowerCase()) {
        case 'clear':
          return Colors.yellow;
        case 'clouds':
          return Colors.white70;
        case 'rain':
          return Colors.white54;
        case 'drizzle':
          return Colors.white70;
        case 'thunderstorm':
          return Colors.lightBlueAccent;
        case 'snow':
          return Colors.white;
        default:
          return Colors.white70;
      }
    }

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: AppDesigns.getDynamicBackground(_weather?.timezone),

        child: SafeArea(
          child: _isLoading ? const Center(
              child: CircularProgressIndicator(
                color: Colors.white,
              )
          ) : _errorMessage.isNotEmpty ? Center(
            child: Text(_errorMessage,
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold
            )
            )
          ) : Column(
          children: [
            const SizedBox(height: 20),

            CitySearch(
              onCitySelected: (selectedCity){
                _updateWeatherByCity(selectedCity);
              },
            ),
            const SizedBox(height: 20),
            Text(
                _weather?.cityName ?? 'Unknown',
              style: TextStyle(
                fontSize: 32,
                color: Colors.white
              ),
            ),

            Padding(
                padding: EdgeInsets.only(left: 24),
            child:
            Text(
              '${_weather?.temperature.round()}°',
              style: TextStyle(
                fontSize: 84,
                color: Colors.white,
                fontWeight: FontWeight.w200,
                height: 1
              ),
            ),
      ),

            Text(
              '${_weather?.info_weather.toString()}',
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
              ),
            ),

            Text(
              'H:${_weather?.temperatureMax.round()}° L:${_weather?.temperatureMin.round()}°',
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold
              ),
            ),

            Expanded(
              child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                )
              ),

              child: ListView.builder(
                shrinkWrap: true,
                  itemCount: _forecast.length,
                  itemBuilder: (context, index){
                  final day = _forecast[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12), // Відступи між рядками
                    child: Row(
                      children: [
                        SizedBox(
                          width: 110,
                          child: Text(
                            day.day,
                            style: const TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ),

                        Expanded(
                          child: Icon(
                            _getWeatherIcon(day.condition),
                            color: _getWeatherColor(day.condition),
                          ),
                        ),

                        SizedBox(
                          width: 110,
                          child: Text(
                            '${day.temp.round()}°C | ${day.humidity}%',
                            textAlign: TextAlign.right,
                            style: const TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  );
                  },
              ),
            )
            )
          ],
        ),
      ),
      )
    );
  }
}
