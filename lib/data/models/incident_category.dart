// Enum for Incident Category
import 'package:hive/hive.dart';

part 'incident_category.g.dart';

@HiveType(typeId: 1)
enum IncidentCategory {
  @HiveField(0)
  Medical,
  @HiveField(1)
  Fire,
  @HiveField(2)
  Security,
  @HiveField(3)
  Other,
}
