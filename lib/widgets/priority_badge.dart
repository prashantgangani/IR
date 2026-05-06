import 'package:flutter/material.dart';
import '../data/models/incident_priority.dart';

class PriorityBadge extends StatelessWidget {
  final IncidentPriority priority;
  const PriorityBadge({super.key, required this.priority});

  Color get _color {
    switch (priority) {
      case IncidentPriority.Low:
        return Colors.green;
      case IncidentPriority.Medium:
        return Colors.orange;
      case IncidentPriority.High:
        return Colors.deepOrange;
      case IncidentPriority.Critical:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _color, width: 1),
      ),
      child: Text(
        priority.name,
        style: TextStyle(
          color: _color,
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
      ),
    );
  }
}
