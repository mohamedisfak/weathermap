import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../model/weather_model.dart';

class WeatherCard extends StatelessWidget {
  final Weather weather;
  final VoidCallback onTap;

  const WeatherCard({required this.weather, required this.onTap, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Weather info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      weather.cityName,
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Text('${weather.temp}°C',
                        style: const TextStyle(fontSize: 18)),
                    Text(weather.description),
                  ],
                ),
              ),

              // Lottie animation
              Lottie.asset(
                weather.icon.isNotEmpty
                    ? _getLottieAnimation(weather.icon)
                    : 'assets/lottie/cloudy.json',
                width: 80,
                height: 80,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Returns the correct Lottie animation based on OpenWeatherMap icon code
  String _getLottieAnimation(String iconCode) {
    if (iconCode.startsWith('01')) {
      // Clear sky
      return 'assets/lottie/sunny.json';
    } else if (iconCode.startsWith('02') ||
        iconCode.startsWith('03') ||
        iconCode.startsWith('04')) {
      // Few clouds / scattered clouds / broken clouds
      return 'assets/lottie/cloudy.json';
    } else if (iconCode.startsWith('09') ||
        iconCode.startsWith('10') ||
        iconCode.startsWith('11')) {
      // Rain / shower / thunderstorm
      return 'assets/lottie/rain.json';
    } else {
      // Default
      return 'assets/lottie/cloudy.json';
    }
  }
}
