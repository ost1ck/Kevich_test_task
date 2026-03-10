import 'dart:async';
import 'package:flutter/material.dart';
import 'package:weather_app/screens/weather_screen.dart';
import 'package:weather_app/utils/app_designs.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override

  void initState(){
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const WeatherScreen()
        )
      );
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: AppDesigns.getDynamicBackground(null),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.sunny,
                  color: Colors.yellow,
                size: 50,
              ),
              RichText(
                  text: TextSpan(
                    style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                    ),
                    children: [
                      TextSpan(
                        text: 'K',
                        style: TextStyle(
                            color: Colors.orange
                        )
                      ),
                      TextSpan(
                        text: 'evych Solutions',
                        style: TextStyle(
                            color: Colors.white
                        )
                      )
                    ]
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }
}
