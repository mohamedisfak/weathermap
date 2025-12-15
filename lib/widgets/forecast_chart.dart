import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../model/forecast_model.dart';
import '../services/weather_service.dart';

class ForecastChart extends StatefulWidget {
  final String city;

  const ForecastChart({super.key, required this.city});

  @override
  State<ForecastChart> createState() => _ForecastChartState();
}

class _ForecastChartState extends State<ForecastChart> {
  List<Forecast> forecastData = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchForecast();
  }

  Future<void> _fetchForecast() async {
    final service = WeatherService();
    final data = await service.get5DayForecast(widget.city);

    if (!mounted) return;

    setState(() {
      forecastData = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return SfCartesianChart(
      primaryXAxis: CategoryAxis(),
      title: ChartTitle(text: '5-Day Forecast'),
      series: <CartesianSeries<Forecast, String>>[
        LineSeries<Forecast, String>(
          dataSource: forecastData,
          xValueMapper: (Forecast f, _) =>
              '${f.dateTime.day}/${f.dateTime.month}',
          yValueMapper: (Forecast f, _) => f.temp,
          dataLabelSettings: const DataLabelSettings(isVisible: true),
        ),
      ],
    );
  }
}
