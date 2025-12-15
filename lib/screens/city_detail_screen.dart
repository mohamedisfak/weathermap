import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/forecast_chart.dart';
import '../services/weather_service.dart';
import '../model/weather_model.dart';

class CityDetailScreen extends StatefulWidget {
  final String city;

  CityDetailScreen({required this.city, Key? key}) : super(key: key);

  @override
  _CityDetailScreenState createState() => _CityDetailScreenState();
}

class _CityDetailScreenState extends State<CityDetailScreen> {
  late WeatherService _service;
  Weather? _weather;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _service = WeatherService();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    try {
      final data = await _service.getWeatherByCity(widget.city);
      setState(() {
        _weather = data;
        _isLoading = false;
      });
    } catch (e) {
      print(e);
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.city),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () {
              weatherProvider.addFavorite(widget.city);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Added to favorites')),
              );
            },
          )
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _weather == null
              ? Center(child: Text('Weather not found'))
              : SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Temperature
                      Text('${_weather!.temp}°C',
                          style: TextStyle(fontSize: 48)),
                      SizedBox(height: 8),

                      // Weather description
                      Text(_weather!.description,
                          style: TextStyle(fontSize: 24)),
                      SizedBox(height: 20),

                      // 5-Day Forecast chart
                      ForecastChart(city: widget.city),
                    ],
                  ),
                ),
    );
  }
}
