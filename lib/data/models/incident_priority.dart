// Enum for Incident Priority
import 'package:hive/hive.dart';

part 'incident_priority.g.dart';

@HiveType(typeId: 2)
enum IncidentPriority {
  @HiveField(0)
  Low,
  @HiveField(1)
  Medium,
  @HiveField(2)
  High,
  @HiveField(3)
  Critical,
}
