import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_screen.dart';
import 'onboarding_screen.dart';
import 'wallpaper_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Wallpaper & Notification Services
  await WallpaperService.init();

  final prefs = await SharedPreferences.getInstance();
  final bool onboardingTrue = prefs.getBool('onboarding_completed') ?? false;

  runApp(DailyMuralApp(onboardingCompleted: onboardingTrue));
}

class DailyMuralApp extends StatelessWidget {
  final bool onboardingCompleted;

  const DailyMuralApp({Key? key, required this.onboardingCompleted}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DailyMural',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: Colors.white,
        colorScheme: const ColorScheme.dark(
          primary: Colors.white,
          secondary: Colors.grey,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
        ),
        useMaterial3: true,
      ),
      home: onboardingCompleted ? const HomeScreen() : const OnboardingScreen(),
    );
  }
}
