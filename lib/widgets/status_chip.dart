import 'package:flutter/material.dart';

class StatusChip extends StatelessWidget {
  final String status;
  const StatusChip({super.key, required this.status});

  Color get _color {
    switch (status) {
      case 'Reported':
        return Colors.blue;
      case 'In Progress':
        return Colors.orange;
      case 'Resolved':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(status),
      backgroundColor: _color.withOpacity(0.15),
      labelStyle: TextStyle(color: _color, fontWeight: FontWeight.w600),
      side: BorderSide(color: _color, width: 1),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
    );
  }
}
