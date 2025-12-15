import 'package:flutter/material.dart';

class AlertsScreen extends StatelessWidget {
  final List<Map<String, String>> alerts = [
    {'title': 'Rain Alert', 'message': 'Heavy rain expected tomorrow!'},
    {'title': 'Heat Alert', 'message': 'High temperature today!'},
    {'title': 'Wind Alert', 'message': 'Strong wind expected!'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Weather Alerts')),
      body: ListView.builder(
        itemCount: alerts.length,
        itemBuilder: (context, index) {
          final alert = alerts[index];
          return Card(
            color: Colors.orange[100],
            margin: EdgeInsets.all(8),
            child: ListTile(
              title: Text(alert['title']!,
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(alert['message']!),
              leading: Icon(Icons.warning, color: Colors.red),
            ),
          );
        },
      ),
    );
  }
}
