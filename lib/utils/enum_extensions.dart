import 'package:flutter/material.dart';
import 'package:med_reminder/data/med.dart';

extension TimeExtension on Time {
  String toShortString() {
    switch (this) {
      case Time.morning:
        return 'Morning';
      case Time.noon:
        return 'Noon';
      case Time.night:
        return 'Night';
    }
  }

  IconData get icon {
    switch (this) {
      case Time.morning:
        return Icons.wb_sunny;
      case Time.noon:
        return Icons.flare;
      case Time.night:
        return Icons.mode_night;
    }
  }
}

extension StomachStatusForDosageExtension on StomachStatusForDosage {
  String toShortString() {
    switch (this) {
      case StomachStatusForDosage.anytime:
        return 'Anytime';
      case StomachStatusForDosage.full:
        return 'Full';
      case StomachStatusForDosage.empty:
        return 'Empty';
    }
  }

  IconData get icon {
    switch (this) {
      case StomachStatusForDosage.anytime:
        return Icons.schedule;
      case StomachStatusForDosage.full:
        return Icons.fastfood;
      case StomachStatusForDosage.empty:
        return Icons.hourglass_empty;
    }
  }
}

extension StringExtension on String {
  Time toTime() {
    switch (this) {
      case 'Morning':
        return Time.morning;
      case 'Noon':
        return Time.noon;
      case 'Night':
        return Time.night;
      default:
        throw Exception('Invalid time string');
    }
  }

  StomachStatusForDosage toStomachStatusForDosage() {
    switch (this) {
      case 'Anytime':
        return StomachStatusForDosage.anytime;
      case 'Full':
        return StomachStatusForDosage.full;
      case 'Empty':
        return StomachStatusForDosage.empty;
      default:
        throw Exception('Invalid stomach status string');
    }
  }
}
