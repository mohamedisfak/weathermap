import 'package:flutter/material.dart';
import '../model/weather_model.dart';
import '../services/weather_service.dart';
import 'package:hive/hive.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherService _service = WeatherService();
  Weather? _weather;
  bool _isLoading = false;

  Weather? get weather => _weather;
  bool get isLoading => _isLoading;

  Future<void> fetchWeather(String city) async {
    _isLoading = true;
    notifyListeners();

    try {
      _weather = await _service.getWeatherByCity(city);
    } catch (e) {
      print('Error fetching weather: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  // Favorites
  Box favoritesBox = Hive.box('favorites');

  void addFavorite(String city) {
    if (!favoritesBox.values.contains(city)) {
      favoritesBox.add(city);
      notifyListeners();
    }
  }

  void removeFavorite(int index) {
    favoritesBox.deleteAt(index);
    notifyListeners();
  }

  List<String> getFavorites() {
    return favoritesBox.values.cast<String>().toList();
  }
}
