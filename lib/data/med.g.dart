// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'med.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MedicineAdapter extends TypeAdapter<Medicine> {
  @override
  final int typeId = 0;

  @override
  Medicine read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Medicine(
      name: fields[0] as String,
      otherNames: fields[1] as String?,
      userName: fields[2] as String,
      times: (fields[3] as List).cast<Time>(),
      photoPaths: (fields[4] as List).cast<String>(),
      dosage: fields[5] as String,
      stomachStatusForDosage: fields[6] as StomachStatusForDosage,
    );
  }

  @override
  void write(BinaryWriter writer, Medicine obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.otherNames)
      ..writeByte(2)
      ..write(obj.userName)
      ..writeByte(3)
      ..write(obj.times)
      ..writeByte(4)
      ..write(obj.photoPaths)
      ..writeByte(5)
      ..write(obj.dosage)
      ..writeByte(6)
      ..write(obj.stomachStatusForDosage);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MedicineAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TimeAdapter extends TypeAdapter<Time> {
  @override
  final int typeId = 1;

  @override
  Time read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Time.morning;
      case 1:
        return Time.noon;
      case 2:
        return Time.night;
      default:
        return Time.morning;
    }
  }

  @override
  void write(BinaryWriter writer, Time obj) {
    switch (obj) {
      case Time.morning:
        writer.writeByte(0);
        break;
      case Time.noon:
        writer.writeByte(1);
        break;
      case Time.night:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TimeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class StomachStatusForDosageAdapter
    extends TypeAdapter<StomachStatusForDosage> {
  @override
  final int typeId = 2;

  @override
  StomachStatusForDosage read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return StomachStatusForDosage.anytime;
      case 1:
        return StomachStatusForDosage.full;
      case 2:
        return StomachStatusForDosage.empty;
      default:
        return StomachStatusForDosage.anytime;
    }
  }

  @override
  void write(BinaryWriter writer, StomachStatusForDosage obj) {
    switch (obj) {
      case StomachStatusForDosage.anytime:
        writer.writeByte(0);
        break;
      case StomachStatusForDosage.full:
        writer.writeByte(1);
        break;
      case StomachStatusForDosage.empty:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StomachStatusForDosageAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
