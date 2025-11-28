import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:med_reminder/services/notification_service.dart';
import 'package:timezone/timezone.dart' as tz;

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _morningReminder = false;
  bool _noonReminder = false;
  bool _nightReminder = false;

  final NotificationService _notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _morningReminder = prefs.getBool('morningReminder') ?? false;
      _noonReminder = prefs.getBool('noonReminder') ?? false;
      _nightReminder = prefs.getBool('nightReminder') ?? false;
    });
  }

  Future<void> _updateSetting(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  void _handleReminderChange(bool value, String reminderType) {
    setState(() {
      if (reminderType == 'morning') {
        _morningReminder = value;
        _updateSetting('morningReminder', value);
        if (value) {
          _notificationService.scheduleDailyNotification(
            0,
            'Morning Reminder',
            'Time to take your morning medicine',
            _nextInstanceOfTime(8),
          );
        } else {
          _notificationService.cancelNotification(0);
        }
      } else if (reminderType == 'noon') {
        _noonReminder = value;
        _updateSetting('noonReminder', value);
        if (value) {
          _notificationService.scheduleDailyNotification(
            1,
            'Noon Reminder',
            'Time to take your noon medicine',
            _nextInstanceOfTime(13),
          );
        } else {
          _notificationService.cancelNotification(1);
        }
      } else if (reminderType == 'night') {
        _nightReminder = value;
        _updateSetting('nightReminder', value);
        if (value) {
          _notificationService.scheduleDailyNotification(
            2,
            'Night Reminder',
            'Time to take your night medicine',
            _nextInstanceOfTime(20),
          );
        } else {
          _notificationService.cancelNotification(2);
        }
      }
    });
  }

  tz.TZDateTime _nextInstanceOfTime(int hour) {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledDate =
        tz.TZDateTime(tz.local, now.year, now.month, now.day, hour);
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Morning Reminder'),
            value: _morningReminder,
            onChanged: (value) => _handleReminderChange(value, 'morning'),
          ),
          SwitchListTile(
            title: const Text('Noon Reminder'),
            value: _noonReminder,
            onChanged: (value) => _handleReminderChange(value, 'noon'),
          ),
          SwitchListTile(
            title: const Text('Night Reminder'),
            value: _nightReminder,
            onChanged: (value) => _handleReminderChange(value, 'night'),
          ),
        ],
      ),
    );
  }
}
 