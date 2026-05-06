import 'package:flutter/material.dart';
import '../data/models/incident.dart';
import '../data/models/incident_category.dart';
import '../data/models/incident_priority.dart';
import '../data/local/incident_local_data_source.dart';

class IncidentProvider extends ChangeNotifier {
  final IncidentLocalDataSource _localDataSource = IncidentLocalDataSource();

  List<Incident> _incidents = [];
  List<Incident> get incidents => _incidents;

  // --- Filtering and Search Logic ---
  List<Incident> _filteredIncidents = [];
  List<Incident> get filteredIncidents => _filteredIncidents;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  String? _statusFilter;
  String? get statusFilter => _statusFilter;
  set statusFilter(String? value) {
    _statusFilter = value;
    _applyFilters();
  }

  IncidentPriority? _priorityFilter;
  IncidentPriority? get priorityFilter => _priorityFilter;
  set priorityFilter(IncidentPriority? value) {
    _priorityFilter = value;
    _applyFilters();
  }

  IncidentCategory? _categoryFilter;
  IncidentCategory? get categoryFilter => _categoryFilter;
  set categoryFilter(IncidentCategory? value) {
    _categoryFilter = value;
    _applyFilters();
  }

  void clearFilters() {
    _statusFilter = null;
    _priorityFilter = null;
    _categoryFilter = null;
    _searchQuery = '';
    _applyFilters();
  }

  IncidentProvider() {
    _loadIncidents();
  }

  Future<void> _loadIncidents() async {
    _incidents = _localDataSource.getAllIncidents();
    _applyFilters();
  }

  Future<void> addIncident(Incident incident) async {
    await _localDataSource.addIncident(incident);
    _incidents.add(incident);
    _applyFilters();
  }

  void searchIncidents(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void _applyFilters() {
    List<Incident> temp = List.from(_incidents);
    // Search
    if (_searchQuery.isNotEmpty) {
      temp = temp.where((i) =>
        i.id.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        i.title.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }
    // Status
    if (_statusFilter != null) {
      temp = temp.where((i) => i.status == _statusFilter).toList();
    }
    // Priority
    if (_priorityFilter != null) {
      temp = temp.where((i) => i.priority == _priorityFilter).toList();
    }
    // Category
    if (_categoryFilter != null) {
      temp = temp.where((i) => i.category == _categoryFilter).toList();
    }
    // Sort: Priority (Critical→Low), then latest timestamp
    temp.sort((a, b) {
      int priorityOrder = b.priority.index.compareTo(a.priority.index);
      if (priorityOrder != 0) return priorityOrder;
      return b.timestamp.compareTo(a.timestamp);
    });
    _filteredIncidents = temp;
    notifyListeners();
  }
}