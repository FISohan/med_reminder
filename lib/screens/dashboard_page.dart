import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:med_reminder/data/med.dart';
import 'package:med_reminder/widgets/medicine_list_item.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final medicinesBox = Hive.box<Medicine>('meds');

    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: medicinesBox.listenable(),
        builder: (context, Box<Medicine> box, _) {
          if (box.values.isEmpty) {
            return const Center(
              child: Text("No medicines have been added yet."),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(8.0),
            itemCount: box.values.length,
            itemBuilder: (context, index) {
              final medicine = box.getAt(index);
              final medicineKey = box.keyAt(index);

              if (medicine == null) {
                return const SizedBox.shrink(); // Should not happen
              }

              return MedicineListItem(
                medicine: medicine,
                medicineKey: medicineKey,
              );
            },
          );
        },
      ),
    );
  }
}
