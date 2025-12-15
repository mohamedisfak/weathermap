import 'package:dio/dio.dart';
import '../model/weather_model.dart';
import '../model/forecast_model.dart';

class WeatherService {
  final Dio _dio = Dio();
  final String apiKey =
      'a71fc3c6aa17022bb9c505e7695c20b1'; // Replace with your OpenWeatherMap API key

  /// Fetch current weather by city
  Future<Weather> getWeatherByCity(String city) async {
    final response = await _dio.get(
      'https://api.openweathermap.org/data/2.5/weather',
      queryParameters: {
        'q': city,
        'appid': apiKey,
        'units': 'metric',
      },
    );

    final data = response.data;
    return Weather(
      cityName: data['name'],
      temp: data['main']['temp'].toDouble(),
      description: data['weather'][0]['description'],
      icon: data['weather'][0]['icon'],
    );
  }

  /// Fetch 5-day forecast by city
  Future<List<Forecast>> get5DayForecast(String city) async {
    final response = await _dio.get(
      'https://api.openweathermap.org/data/2.5/forecast',
      queryParameters: {
        'q': city,
        'appid': apiKey,
        'units': 'metric',
      },
    );

    List<Forecast> forecastList = [];
    for (var item in response.data['list']) {
      forecastList.add(Forecast(
        dateTime: DateTime.parse(item['dt_txt']),
        temp: (item['main']['temp'] as num).toDouble(),
      ));
    }
    return forecastList;
  }
}
