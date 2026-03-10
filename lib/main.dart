import 'package:flutter/material.dart';
import 'package:weather_app/screens/splash_screen.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future <void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget{
  const WeatherApp ({super.key});

  @override
  Widget build (BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      home: const SplashScreen()
    );
  }
}