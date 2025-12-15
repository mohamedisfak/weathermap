import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import 'city_detail_screen.dart'; // assuming you have this screen

class FavoritesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);
    final favorites = weatherProvider.getFavorites();

    return Scaffold(
      appBar: AppBar(title: Text('Favorites')),
      body: favorites.isEmpty
          ? Center(child: Text('No favorite cities'))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final city = favorites[index];
                return ListTile(
                  title: Text(city),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => weatherProvider.removeFavorite(index),
                  ),
                  onTap: () async {
                    // Fetch weather first
                    await weatherProvider.fetchWeather(city);

                    // Then navigate to CityDetailScreen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CityDetailScreen(city: city),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
