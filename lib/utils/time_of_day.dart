import 'package:med_reminder/data/med.dart';

Time getCurrentTime() {
  final hour = DateTime.now().hour;
  if (hour >= 5 && hour < 12) {
    // 5:00 AM to 11:59 AM
    return Time.morning;
  } else if (hour >= 12 && hour < 17) {
    // 12:00 PM to 4:59 PM
    return Time.noon;
  } else {
    // 5:00 PM to 4:59 AM
    return Time.night;
  }
}
