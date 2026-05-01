import 'dart:math';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:workmanager/workmanager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:async_wallpaper/async_wallpaper.dart';
import 'package:flutter/services.dart';

import 'facts_data.dart';

const fetchBackground = "fetchBackground";

/// Initialize Flutter Local Notifications
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> initializeNotifications() async {
  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');
  const InitializationSettings initializationSettings =
      InitializationSettings(android: initializationSettingsAndroid);
  await flutterLocalNotificationsPlugin.initialize(initializationSettings);
}

/// The callback function for WorkManager
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final bool isEnabled = prefs.getBool('is_enabled') ?? true;
      
      if (!isEnabled) return Future.value(true);

      // Select random wallpaper
      final random = Random();
      final String wallpaperUrl = curatedWallpapers[random.nextInt(curatedWallpapers.length)];

      // Select random fact based on chosen category
      final String category = prefs.getString('category') ?? 'Motivational';
      final List<String> facts = factsDatabase[category] ?? factsDatabase['Motivational']!;
      final String randomFact = facts[random.nextInt(facts.length)];

      // 1. Set Wallpaper
      try {
        await AsyncWallpaper.setWallpaper(
          url: wallpaperUrl,
          wallpaperLocation: AsyncWallpaper.LOCK_SCREEN,
          toastDetails: "Wallpaper Changed",
          errorToastDetails: "Error setting wallpaper"
        );
      } on PlatformException catch (e) {
        print("Failed to set wallpaper: \${e.message}");
      }

      // 2. Show persistent notification with the fact
      const AndroidNotificationDetails androidPlatformChannelSpecifics =
          AndroidNotificationDetails(
        'daily_mural_channel',
        'DailyMural Notifications',
        channelDescription: 'Facts and quotes on lock screen',
        importance: Importance.low, // Low importance so it doesn't buzz, but stays visible
        priority: Priority.low,
        ongoing: true, // Make it persistent
        visibility: NotificationVisibility.public, // Show on lock screen unconditionally
      );
      const NotificationDetails platformChannelSpecifics =
          NotificationDetails(android: androidPlatformChannelSpecifics);

      await flutterLocalNotificationsPlugin.show(
        0,
        'Daily $category',
        randomFact,
        platformChannelSpecifics,
      );

      // Cache next few images (implementation omitted for brevity, but cached_network_image handles image caching largely)
      
    } catch (err) {
      print(err.toString());
      throw Exception(err);
    }
    return Future.value(true);
  });
}

class WallpaperService {
  static Future<void> init() async {
    await Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: false,
    );
    await initializeNotifications();
  }

  /// Update the frequency of the background task
  static Future<void> updateSchedule() async {
    final prefs = await SharedPreferences.getInstance();
    final String frequency = prefs.getString('frequency') ?? 'Daily';
    final bool isEnabled = prefs.getBool('is_enabled') ?? true;

    await Workmanager().cancelAll();

    if (!isEnabled) return;

    Duration interval = const Duration(hours: 24);
    if (frequency == 'Every hour') {
      interval = const Duration(hours: 1);
    } else if (frequency == 'Every unlock') {
      // NOTE: WorkManager minimum interval is 15 minutes. 
      // For literal "Every Unlock", an Android Foreground Service with a BroadcastReceiver 
      // for ACTION_USER_PRESENT must be written natively. 
      // We fall back to 15 minutes in pure Flutter WorkManager.
      interval = const Duration(minutes: 15); 
    }

    await Workmanager().registerPeriodicTask(
      "1",
      fetchBackground,
      frequency: interval,
      constraints: Constraints(
        networkType: NetworkType.connected, // Only run when internet is available
      )
    );
  }
}
