import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/incident_provider.dart';
import '../widgets/incident_card.dart';
import '../data/models/incident_category.dart';
import '../data/models/incident_priority.dart';
import 'incident_details_screen.dart';

class IncidentListScreen extends StatelessWidget {
  const IncidentListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<IncidentProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Incidents'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterDialog(context, provider),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search by ID or Title',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: provider.searchIncidents,
            ),
          ),
          Expanded(
            child: Builder(
              builder: (context) {
                final incidents = provider.filteredIncidents;
                if (incidents.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.report_gmailerrorred, size: 64, color: Colors.grey),
                        SizedBox(height: 12),
                        Text('No incidents found', style: TextStyle(fontSize: 18, color: Colors.grey)),
                      ],
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: incidents.length,
                  itemBuilder: (context, idx) {
                    final incident = incidents[idx];
                    return IncidentCard(
                      incident: incident,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => IncidentDetailsScreen(incident: incident),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/report'),
        tooltip: 'Report Incident',
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showFilterDialog(BuildContext context, IncidentProvider provider) {
    showDialog(
      context: context,
      builder: (context) {
        String? status = provider.statusFilter;
        IncidentPriority? priority = provider.priorityFilter;
        IncidentCategory? category = provider.categoryFilter;
        return AlertDialog(
          title: const Text('Filter Incidents'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                DropdownButtonFormField<String>(
                  value: status,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: ['Reported', 'In Progress', 'Resolved']
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (val) => status = val,
                  isExpanded: true,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<IncidentPriority>(
                  value: priority,
                  decoration: const InputDecoration(labelText: 'Priority'),
                  items: IncidentPriority.values
                      .map((p) => DropdownMenuItem(value: p, child: Text(p.name)))
                      .toList(),
                  onChanged: (val) => priority = val,
                  isExpanded: true,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<IncidentCategory>(
                  value: category,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: IncidentCategory.values
                      .map((c) => DropdownMenuItem(value: c, child: Text(c.name)))
                      .toList(),
                  onChanged: (val) => category = val,
                  isExpanded: true,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                provider.clearFilters();
                Navigator.pop(context);
              },
              child: const Text('Clear'),
            ),
            ElevatedButton(
              onPressed: () {
                provider.statusFilter = status;
                provider.priorityFilter = priority;
                provider.categoryFilter = category;
                Navigator.pop(context);
              },
              child: const Text('Apply'),
            ),
          ],
        );
      },
    );
  }
}
