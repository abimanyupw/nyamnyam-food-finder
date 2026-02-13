import 'package:flutter/material.dart';
import 'package:workmanager/workmanager.dart';
import 'package:dicoding_restaurant_app/utils/date_time_helper.dart';

class SchedulingProvider extends ChangeNotifier {
  bool _isScheduled = false;
  bool get isScheduled => _isScheduled;

  Future<void> scheduledRestaurant(bool value) async {
    _isScheduled = value;
    if (_isScheduled) {
      debugPrint('Daily Reminder Activated');
      await Workmanager().registerPeriodicTask(
        "1",
        "daily_reminder",
        frequency: const Duration(hours: 24),
        initialDelay: DateTimeHelper.nextExecution(),
        constraints: Constraints(networkType: NetworkType.connected),
      );
    } else {
      debugPrint('Daily Reminder Deactivated');
      await Workmanager().cancelByUniqueName("1");
    }
    notifyListeners();
  }
}
