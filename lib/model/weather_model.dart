class Weather {
  final String cityName;
  final double temp;
  final String description;
  final String icon;

  Weather({
    required this.cityName,
    required this.temp,
    required this.description,
    required this.icon,
  });

  /// Factory constructor to create Weather from JSON response
  factory Weather.fromJson(Map<String, dynamic> json) {
    // Safely extract main and weather fields
    final main = json['main'];
    final weatherList = json['weather'] as List<dynamic>;
    final weather = weatherList.isNotEmpty ? weatherList[0] : {};

    return Weather(
      cityName: json['name'] ?? 'Unknown',
      temp: (main?['temp'] ?? 0).toDouble(),
      description: weather['description'] ?? 'No description',
      icon: weather['icon'] ?? '01d',
    );
  }

  /// Convert Weather to JSON (optional, if needed)
  Map<String, dynamic> toJson() {
    return {
      'name': cityName,
      'main': {'temp': temp},
      'weather': [
        {
          'description': description,
          'icon': icon,
        }
      ],
    };
  }
}
