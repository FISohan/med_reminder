import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:med_reminder/data/med.dart';
import 'package:med_reminder/services/notification_service.dart';
import 'package:med_reminder/utils/time_of_day.dart';
import 'package:med_reminder/widgets/medicine_card.dart';

class HomePage extends StatelessWidget {
  final String? selectedUsername;

  const HomePage({super.key, required this.selectedUsername});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final medicinesBox = Hive.box<Medicine>('meds');
    final currentTime = getCurrentTime();
    final NotificationService notificationService = NotificationService();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Today's Medicines", style: textTheme.titleLarge),
                TextButton(
                  onPressed: () {
                    final currentTime = getCurrentTime();
                    if (currentTime == Time.morning) {
                      notificationService.cancelNotification(0);
                    } else if (currentTime == Time.noon) {
                      notificationService.cancelNotification(1);
                    } else if (currentTime == Time.night) {
                      notificationService.cancelNotification(2);
                    }
                  },
                  child: const Text('Marked as Taken'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: medicinesBox.listenable(),
                builder: (context, Box<Medicine> box, _) {
                  if (selectedUsername == null) {
                    return const Center(
                      child: Text("Please add or select a user."),
                    );
                  }

                  final filteredMeds = box.values
                      .where(
                        (med) =>
                            med.userName == selectedUsername &&
                            med.times.contains(currentTime),
                      )
                      .toList();

                  if (filteredMeds.isEmpty) {
                    return const Center(
                      child: Text("No medicines for this time."),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.only(top: 10),
                    itemCount: filteredMeds.length,
                    itemBuilder: (context, index) {
                      return MedicineCard(medicine: filteredMeds[index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
