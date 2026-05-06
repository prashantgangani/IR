import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hive/hive.dart';
import '../models/incident.dart';
import '../../core/constants/app_constants.dart';

class SyncService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> syncIncidents() async {
    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity == ConnectivityResult.none) {
      throw Exception('No internet connection');
    }

    final box = Hive.box<Incident>(AppConstants.incidentsBox);
    final unsynced = box.values.where((i) => !i.isSynced).toList();

    for (final incident in unsynced) {
      try {
        await _firestore.collection('incidents').doc(incident.id).set(incident.toMap());
        incident.isSynced = true;
        await incident.save();
      } catch (e) {
        // Log or handle error, continue
      }
    }
  }

  Stream<List<Incident>> getRemoteIncidentsStream() {
    return _firestore.collection('incidents').snapshots().map((snapshot) =>
      snapshot.docs.map((doc) => Incident.fromMap(doc.data())).toList()
    );
  }
}
