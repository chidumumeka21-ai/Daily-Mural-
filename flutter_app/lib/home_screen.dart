import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'settings_screen.dart';
import 'facts_data.dart';
import 'wallpaper_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isEnabled = true;
  String _currentWallpaper = '';
  String _currentFact = '';

  @override
  void initState() {
    super.initState();
    _loadPreferences();
    _loadRandomPreview();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isEnabled = prefs.getBool('is_enabled') ?? true;
    });
  }

  void _loadRandomPreview() async {
    final prefs = await SharedPreferences.getInstance();
    final String category = prefs.getString('category') ?? 'Motivational';
    final List<String> facts = factsDatabase[category] ?? factsDatabase['Motivational']!;
    
    final random = Random();
    setState(() {
      _currentWallpaper = curatedWallpapers[random.nextInt(curatedWallpapers.length)];
      _currentFact = facts[random.nextInt(facts.length)];
    });
  }

  Future<void> _toggleService(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_enabled', value);
    setState(() {
      _isEnabled = value;
    });
    WallpaperService.updateSchedule();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image (Current Wallpaper Preview)
          if (_currentWallpaper.isNotEmpty)
            Positioned.fill(
              child: CachedNetworkImage(
                imageUrl: _currentWallpaper,
                fit: BoxFit.cover,
                placeholder: (context, url) => const Center(child: CircularProgressIndicator(color: Colors.white)),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),
            
          // Dark Overlay
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.5),
            ),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "DailyMural",
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.settings, color: Colors.white, size: 28),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const SettingsScreen()),
                          ).then((_) => _loadRandomPreview()); // Reload preview on return
                        },
                      )
                    ],
                  ),
                ),

                const Spacer(),

                // Daily Fact Preview
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Column(
                    children: [
                      const Icon(Icons.format_quote, color: Colors.white54, size: 40),
                      const SizedBox(height: 10),
                      Text(
                        _currentFact,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Preview of your lock screen",
                        style: TextStyle(color: Colors.white54, fontSize: 14),
                      )
                    ],
                  ),
                ),

                const Spacer(),

                // Toggle Switch Box
                Container(
                  margin: const EdgeInsets.all(24.0),
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(24.0),
                    border: Border.all(color: Colors.white.withOpacity(0.2)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 5)
                      )
                    ]
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _isEnabled ? "Active" : "Paused",
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _isEnabled ? "Wallpaper changing periodically" : "Turn on to update lock screen",
                            style: const TextStyle(color: Colors.white70, fontSize: 13),
                          ),
                        ],
                      ),
                      Switch(
                        value: _isEnabled,
                        onChanged: _toggleService,
                        activeColor: Colors.black,
                        activeTrackColor: Colors.white,
                        inactiveThumbColor: Colors.white54,
                        inactiveTrackColor: Colors.black38,
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
