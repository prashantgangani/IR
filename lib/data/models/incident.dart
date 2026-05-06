// Incident Hive Model
import 'package:hive/hive.dart';
import 'incident_category.dart';
import 'incident_priority.dart';

part 'incident.g.dart';

@HiveType(typeId: 0)
class Incident extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final IncidentCategory category;

  @HiveField(4)
  final IncidentPriority priority;

  @HiveField(5)
  final String location;

  // status should be mutable for admin updates
  @HiveField(6)
  String status;

  @HiveField(7)
  final DateTime timestamp;

  // New fields for sync/admin
  @HiveField(8)
  bool isSynced;

  @HiveField(9)
  String? responder;

  Incident({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.location,
    this.status = 'Reported',
    required this.timestamp,
    this.isSynced = false,
    this.responder,
  });

  // Convert to map for Firestore
  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category.name,
        'priority': priority.name,
        'location': location,
        'status': status,
        'timestamp': timestamp.toIso8601String(),
        'isSynced': isSynced,
        'responder': responder,
      };

  // Create Incident from Firestore map
  factory Incident.fromMap(Map<String, dynamic> map) {
    return Incident(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      category: IncidentCategory.values.firstWhere((e) => e.name == (map['category'] as String), orElse: () => IncidentCategory.Other),
      priority: IncidentPriority.values.firstWhere((e) => e.name == (map['priority'] as String), orElse: () => IncidentPriority.Low),
      location: map['location'] as String? ?? '',
      status: map['status'] as String? ?? 'Reported',
      timestamp: DateTime.tryParse(map['timestamp'] as String? ?? '') ?? DateTime.now(),
      isSynced: map['isSynced'] as bool? ?? true,
      responder: map['responder'] as String?,
    );
  }
}