import 'package:flutter/material.dart';
import '../data/models/incident.dart';
import 'priority_badge.dart';
import 'status_chip.dart';

class IncidentCard extends StatelessWidget {
  final Incident incident;
  final VoidCallback? onTap;
  const IncidentCard({super.key, required this.incident, this.onTap});

  @override
  Widget build(BuildContext context) {
    final isCritical = incident.priority.name == 'Critical';
    return Card(
      elevation: isCritical ? 6 : 2,
      shape: RoundedRectangleBorder(
        side: isCritical
            ? const BorderSide(color: Colors.red, width: 2)
            : BorderSide.none,
        borderRadius: BorderRadius.circular(12),
      ),
      color: isCritical ? Colors.red.withOpacity(0.08) : null,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        title: Text(
          incident.title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                PriorityBadge(priority: incident.priority),
                const SizedBox(width: 8),
                StatusChip(status: incident.status),
                const SizedBox(width: 8),
                Text(
                  incident.category.name,
                  style: const TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              _formatTimestamp(incident.timestamp),
              style: const TextStyle(fontSize: 13, color: Colors.black45),
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }

  String _formatTimestamp(DateTime dt) {
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}  ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }
}
