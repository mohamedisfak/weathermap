import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String selectedRegion = 'US';
  String selectedUnit = 'Metric';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings / Filters')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              initialValue: selectedRegion,
              items: ['US', 'UK', 'IN', 'SL'].map((region) {
                return DropdownMenuItem(value: region, child: Text(region));
              }).toList(),
              onChanged: (val) => setState(() => selectedRegion = val!),
              decoration: InputDecoration(labelText: 'Region'),
            ),
            SizedBox(height: 20),
            DropdownButtonFormField<String>(
              initialValue: selectedUnit,
              items: ['Metric', 'Imperial'].map((unit) {
                return DropdownMenuItem(value: unit, child: Text(unit));
              }).toList(),
              onChanged: (val) => setState(() => selectedUnit = val!),
              decoration: InputDecoration(labelText: 'Units'),
            ),
          ],
        ),
      ),
    );
  }
}
