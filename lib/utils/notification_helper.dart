import 'dart:convert';
import 'dart:math';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:dicoding_restaurant_app/data/restaurant.dart';
import 'package:rxdart/subjects.dart';

final selectNotificationSubject = BehaviorSubject<String>();

class NotificationHelper {
  static NotificationHelper? _instance;
  NotificationHelper._internal() {
    _instance = this;
  }
  factory NotificationHelper() => _instance ?? NotificationHelper._internal();

  // Tambahkan getter plugin agar mudah diakses dari main.dart atau callbackDispatcher
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> initNotifications(
    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin,
  ) async {
    var initializationSettingsAndroid = const AndroidInitializationSettings(
      '@mipmap/ic_launcher', // Sesuai saran sebelumnya agar tidak black screen
    );

    var initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
    );

    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse details) {
        final payload = details.payload;
        if (payload != null) {
          selectNotificationSubject.add(payload);
        }
      },
    );
  }

  Future<void> showNotification(
    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin,
    RestaurantResponse restaurantResponse,
  ) async {
    var channelId = "1";
    var channelName = "channel_01";
    var channelDescription = "restaurant channel";

    var androidPlatformChannelSpecifics = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
      styleInformation: const DefaultStyleInformation(true, true),
    );

    var platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
    );

    // Memilih restoran secara acak sesuai kriteria submission
    var restaurantList = restaurantResponse.restaurants;
    var randomIndex = Random().nextInt(restaurantList.length);
    var restaurant = restaurantList[randomIndex];

    await flutterLocalNotificationsPlugin.show(
      0,
      "Rekomendasi Restoran Hari Ini", // Judul notifikasi
      "Coba menu di ${restaurant.name}!", // Isi notifikasi
      platformChannelSpecifics,
      payload: json.encode(restaurant.toJson()),
    );
  }
}
