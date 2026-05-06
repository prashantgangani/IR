// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incident_category.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class IncidentCategoryAdapter extends TypeAdapter<IncidentCategory> {
  @override
  final int typeId = 1;

  @override
  IncidentCategory read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return IncidentCategory.Medical;
      case 1:
        return IncidentCategory.Fire;
      case 2:
        return IncidentCategory.Security;
      case 3:
        return IncidentCategory.Other;
      default:
        return IncidentCategory.Medical;
    }
  }

  @override
  void write(BinaryWriter writer, IncidentCategory obj) {
    switch (obj) {
      case IncidentCategory.Medical:
        writer.writeByte(0);
        break;
      case IncidentCategory.Fire:
        writer.writeByte(1);
        break;
      case IncidentCategory.Security:
        writer.writeByte(2);
        break;
      case IncidentCategory.Other:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IncidentCategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
