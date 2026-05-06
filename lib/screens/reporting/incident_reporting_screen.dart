import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/incident.dart';
import '../../data/models/incident_category.dart';
import '../../data/models/incident_priority.dart';
import '../../providers/incident_provider.dart';

class IncidentReportingScreen extends StatefulWidget {
  const IncidentReportingScreen({super.key});

  @override
  State<IncidentReportingScreen> createState() => _IncidentReportingScreenState();
}

class _IncidentReportingScreenState extends State<IncidentReportingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  IncidentCategory? _selectedCategory;
  IncidentPriority? _selectedPriority;

  void _submitIncident() async {
    if (_formKey.currentState!.validate() && _selectedCategory != null && _selectedPriority != null) {
      final incident = Incident(
        id: const Uuid().v4(),
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        category: _selectedCategory!,
        priority: _selectedPriority!,
        location: _locationController.text.trim(),
        timestamp: DateTime.now(),
      );
      await Provider.of<IncidentProvider>(context, listen: false).addIncident(incident);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Incident Reported Successfully')),
      );
      _formKey.currentState!.reset();
      _titleController.clear();
      _descriptionController.clear();
      _locationController.clear();
      setState(() {
        _selectedCategory = null;
        _selectedPriority = null;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields.')),
      );
    }
  }

  Color _priorityColor(IncidentPriority? priority) {
    switch (priority) {
      case IncidentPriority.Low:
        return Colors.green;
      case IncidentPriority.Medium:
        return Colors.orange;
      case IncidentPriority.High:
        return Colors.deepOrange;
      case IncidentPriority.Critical:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Report Incident')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) => value == null || value.trim().isEmpty ? 'Title is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
                validator: (value) => value == null || value.trim().isEmpty ? 'Description is required' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<IncidentCategory>(
                value: _selectedCategory,
                decoration: const InputDecoration(labelText: 'Category'),
                items: IncidentCategory.values.map((cat) {
                  return DropdownMenuItem(
                    value: cat,
                    child: Text(cat.name),
                  );
                }).toList(),
                onChanged: (cat) => setState(() => _selectedCategory = cat),
                validator: (value) => value == null ? 'Category is required' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<IncidentPriority>(
                value: _selectedPriority,
                decoration: const InputDecoration(labelText: 'Priority'),
                items: IncidentPriority.values.map((priority) {
                  return DropdownMenuItem(
                    value: priority,
                    child: Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            color: _priorityColor(priority),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Text(priority.name),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (priority) => setState(() => _selectedPriority = priority),
                validator: (value) => value == null ? 'Priority is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(labelText: 'Location'),
                validator: (value) => value == null || value.trim().isEmpty ? 'Location is required' : null,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _submitIncident,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                child: const Text('Submit Incident'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
