import 'dart:io';

import 'package:flutter/material.dart';
import 'package:med_reminder/data/med.dart';
import 'package:med_reminder/utils/enum_extensions.dart';

class MedicineCard extends StatefulWidget {
  final Medicine medicine;

  const MedicineCard({super.key, required this.medicine});

  @override
  State<MedicineCard> createState() => _MedicineCardState();
}

class _MedicineCardState extends State<MedicineCard> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card.filled(
      elevation: 0.5,
      borderOnForeground: true,
      margin: const EdgeInsets.symmetric(vertical: 10.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      clipBehavior: Clip.antiAlias, // Clip the child widgets
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.medicine.photoPaths.isNotEmpty)
            _buildImageSlider(colorScheme),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.medicine.name,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                _buildInfoRow(
                  Icons.medical_services_outlined,
                  "Dosage",
                  widget.medicine.dosage,
                  colorScheme,
                ),
                const SizedBox(height: 6),
                _buildInfoRow(
                  Icons.fastfood_outlined,
                  "Stomach",
                  widget.medicine.stomachStatusForDosage.toShortString(),
                  colorScheme,
                ),
                if (widget.medicine.otherNames?.isNotEmpty == true) ...[
                  const SizedBox(height: 6),
                  _buildInfoRow(
                    Icons.info_outline,
                    "Other Names",
                    widget.medicine.otherNames!,
                    colorScheme,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageSlider(ColorScheme colorScheme) {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.medicine.photoPaths.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Image.file(
                File(widget.medicine.photoPaths[index]),
                fit: BoxFit.cover,
                width: double.infinity,
              );
            },
          ),
        ),
        if (widget.medicine.photoPaths.length > 1) ...[
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(widget.medicine.photoPaths.length, (index) {
              return Container(
                width: 8.0,
                height: 8.0,
                margin: const EdgeInsets.symmetric(
                  vertical: 10.0,
                  horizontal: 2.0,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentPage == index
                      ? colorScheme.primary
                      : colorScheme.secondary.withOpacity(0.4),
                ),
              );
            }),
          ),
        ],
      ],
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value,
    ColorScheme colorScheme,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: colorScheme.primary.withOpacity(0.8)),
        const SizedBox(width: 12),
        Text(
          "$label: ",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Expanded(child: Text(value, style: const TextStyle(fontSize: 16))),
      ],
    );
  }
}
