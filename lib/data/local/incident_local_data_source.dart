// Hive local storage helpers for Incident
import 'package:hive/hive.dart';
import '../../core/constants/app_constants.dart';
import '../models/incident.dart';

class IncidentLocalDataSource {
  final Box<Incident> _incidentBox = Hive.box<Incident>(AppConstants.incidentsBox);

  Future<void> addIncident(Incident incident) async {
    await _incidentBox.put(incident.id, incident);
  }

  List<Incident> getAllIncidents() {
    return _incidentBox.values.toList();
  }
}
