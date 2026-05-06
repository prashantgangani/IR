// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incident_priority.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class IncidentPriorityAdapter extends TypeAdapter<IncidentPriority> {
  @override
  final int typeId = 2;

  @override
  IncidentPriority read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return IncidentPriority.Low;
      case 1:
        return IncidentPriority.Medium;
      case 2:
        return IncidentPriority.High;
      case 3:
        return IncidentPriority.Critical;
      default:
        return IncidentPriority.Low;
    }
  }

  @override
  void write(BinaryWriter writer, IncidentPriority obj) {
    switch (obj) {
      case IncidentPriority.Low:
        writer.writeByte(0);
        break;
      case IncidentPriority.Medium:
        writer.writeByte(1);
        break;
      case IncidentPriority.High:
        writer.writeByte(2);
        break;
      case IncidentPriority.Critical:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IncidentPriorityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
