import 'package:hive/hive.dart';

part 'med.g.dart';

@HiveType(typeId: 0)
class Medicine {
  @HiveField(0)
  final String name;
  @HiveField(1)
  final String? otherNames;
  @HiveField(2)
  final String userName;
  @HiveField(3)
  final List<Time> times;
  @HiveField(4)
  final List<String> photoPaths;
  @HiveField(5)
  final String dosage;
  @HiveField(6)
  final StomachStatusForDosage stomachStatusForDosage;

  Medicine({
    required this.name,
    
    this.otherNames,
    required this.userName,
    required this.times,
    required this.photoPaths,
    required this.dosage,
    required this.stomachStatusForDosage,
  });
}

@HiveType(typeId: 1)
enum Time {
  @HiveField(0)
  morning,
  @HiveField(1)
  noon,
  @HiveField(2)
  night,
}

@HiveType(typeId: 2)
enum StomachStatusForDosage {
  @HiveField(0)
  anytime,
  @HiveField(1)
  full,
  @HiveField(2)
  empty,
}
