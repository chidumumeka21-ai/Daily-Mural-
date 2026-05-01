import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'wallpaper_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _selectedCategory = 'Motivational';
  String _selectedFrequency = 'Daily';

  final List<String> _categories = ['Motivational', 'Science', 'History', 'Fun Facts'];
  final List<String> _frequencies = ['Every unlock', 'Every hour', 'Daily'];

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _selectedCategory = prefs.getString('category') ?? 'Motivational';
      _selectedFrequency = prefs.getString('frequency') ?? 'Daily';
    });
  }

  Future<void> _updateCategory(String? category) async {
    if (category == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('category', category);
    setState(() {
      _selectedCategory = category;
    });
  }

  Future<void> _updateFrequency(String? frequency) async {
    if (frequency == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('frequency', frequency);
    setState(() {
      _selectedFrequency = frequency;
    });
    // Restart the background service with the new schedule
    WallpaperService.updateSchedule();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          const Text(
            "Facts & Quotes Category",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white70),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            decoration: BoxDecoration(
               color: Colors.white.withOpacity(0.05),
               borderRadius: BorderRadius.circular(15.0)
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedCategory,
                dropdownColor: const Color(0xFF1E1E1E),
                isExpanded: true,
                items: _categories.map((String category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: _updateCategory,
              ),
            ),
          ),
          
          const SizedBox(height: 30),

          const Text(
            "Change Frequency",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white70),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            decoration: BoxDecoration(
               color: Colors.white.withOpacity(0.05),
               borderRadius: BorderRadius.circular(15.0)
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedFrequency,
                dropdownColor: const Color(0xFF1E1E1E),
                isExpanded: true,
                items: _frequencies.map((String frequency) {
                  return DropdownMenuItem<String>(
                    value: frequency,
                    child: Text(frequency),
                  );
                }).toList(),
                onChanged: _updateFrequency,
              ),
            ),
          ),
          
          const SizedBox(height: 20),
          
          if (_selectedFrequency == 'Every unlock')
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                "*Note: 'Every unlock' uses the highest frequency allowed by the OS background restrictions (usually every 15 minutes) to conserve battery.",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
            
        ],
      ),
    );
  }
}
