import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/constants/app_constants.dart';
import 'data/models/incident.dart';
import 'data/models/incident_category.dart';
import 'data/models/incident_priority.dart';
import 'providers/incident_provider.dart';
import 'screens/incident_list_screen.dart';
import 'screens/reporting/incident_reporting_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(IncidentCategoryAdapter());
  Hive.registerAdapter(IncidentPriorityAdapter());
  Hive.registerAdapter(IncidentAdapter());
  await Hive.openBox<Incident>(AppConstants.incidentsBox);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => IncidentProvider()),
      ],
      child: MaterialApp(
        title: 'Smart Emergency Response',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const IncidentListScreen(),
          '/report': (context) => const IncidentReportingScreen(),
        },
      ),
    );
  }
}