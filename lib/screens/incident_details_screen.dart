import 'package:flutter/material.dart';
import '../data/models/incident.dart';
import '../widgets/priority_badge.dart';
import '../widgets/status_chip.dart';

class IncidentDetailsScreen extends StatelessWidget {
  final Incident incident;
  const IncidentDetailsScreen({super.key, required this.incident});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Incident Details')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            Text(
              incident.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                PriorityBadge(priority: incident.priority),
                const SizedBox(width: 10),
                StatusChip(status: incident.status),
              ],
            ),
            const SizedBox(height: 20),
            _detailRow('Description', incident.description),
            _detailRow('Category', incident.category.name),
            _detailRow('Location', incident.location),
            _detailRow('Status', incident.status),
            _detailRow('Timestamp', _formatTimestamp(incident.timestamp)),
            _detailRow('Incident ID', incident.id),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  String _formatTimestamp(DateTime dt) {
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}  ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }
}
