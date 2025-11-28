import 'dart:io';
import 'package:flutter/material.dart';
import 'package:med_reminder/data/med.dart';
import 'package:hive/hive.dart'; // Add Hive import for box access

class MedicineListItem extends StatelessWidget {
  final Medicine medicine;
  final int medicineKey;

  const MedicineListItem({
    super.key,
    required this.medicine,
    required this.medicineKey,
  });

  Future<void> _deleteMedicine(BuildContext context) async {
    // Before deleting from Hive, delete associated image files
    for (final path in medicine.photoPaths) {
      try {
        final file = File(path);
        if (await file.exists()) {
          await file.delete();
        }
      } catch (e) {
        debugPrint('Error deleting file $path: $e');
      }
    }

    // Delete from Hive using the key, as Medicine does not extend HiveObject.
    await Hive.box<Medicine>('meds').delete(medicineKey);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('"${medicine.name}" deleted.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _showDeleteConfirmation(BuildContext context) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Deletion'),
          content: Text(
              'Are you sure you want to delete "${medicine.name}"? This action cannot be undone.'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
            ),
            TextButton(
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Delete'),
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Close the dialog
                _deleteMedicine(context);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 8.0),
      child: ListTile(
        leading: CircleAvatar(
          // Use first photo as avatar, or a placeholder icon
          backgroundImage: medicine.photoPaths.isNotEmpty
              ? FileImage(File(medicine.photoPaths.first))
              : null,
          child: medicine.photoPaths.isEmpty
              ? const Icon(Icons.medication_liquid)
              : null,
        ),
        title: Text(medicine.name,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('For: ${medicine.userName}'),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.red),
          onPressed: () => _showDeleteConfirmation(context),
        ),
      ),
    );
  }
}
