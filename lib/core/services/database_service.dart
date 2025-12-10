import 'package:flutter/foundation.dart';
import 'package:realm/realm.dart';
import '../database/realm_config.dart';
import '../models/patient.dart';
import '../models/visit.dart';
import '../models/diagnosis.dart';
import '../models/treatment.dart';
import '../models/user.dart' as app_user;

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  Realm? _realmInstance;
  
  Realm get _realm {
    try {
      _realmInstance ??= RealmConfig.instance;
      return _realmInstance!;
    } catch (e) {
      debugPrint('Error initializing Realm: $e');
      rethrow;
    }
  }

  // Patient operations
  Future<void> createPatient(Patient patient) async {
    _realm.write(() {
      _realm.add(patient);
    });
  }

  Future<void> updatePatient(Patient patient) async {
    _realm.write(() {
      patient.updatedAt = DateTime.now();
      patient.isSynced = false;
    });
  }

  Future<void> deletePatient(String patientId) async {
    final patient = _realm.find<Patient>(patientId);
    if (patient != null) {
      _realm.write(() {
        _realm.delete(patient);
      });
    }
  }

  List<Patient> getAllPatients() {
    try {
      return _realm.all<Patient>().toList();
    } catch (e) {
      debugPrint('Error getting all patients: $e');
      return [];
    }
  }

  Patient? getPatient(String id) {
    try {
      return _realm.find<Patient>(id);
    } catch (e) {
      debugPrint('Error getting patient $id: $e');
      return null;
    }
  }

  List<Patient> searchPatients(String query) {
    return _realm.all<Patient>().where((patient) =>
        patient.firstName.toLowerCase().contains(query.toLowerCase()) ||
        patient.lastName.toLowerCase().contains(query.toLowerCase())).toList();
  }

  // Visit operations
  Future<void> createVisit(Visit visit) async {
    _realm.write(() {
      _realm.add(visit);
    });
  }

  Future<void> updateVisit(Visit visit) async {
    _realm.write(() {
      visit.updatedAt = DateTime.now();
      visit.isSynced = false;
    });
  }

  List<Visit> getPatientVisits(String patientId) {
    return _realm.all<Visit>()
        .where((visit) => visit.patientId == patientId)
        .toList()
      ..sort((a, b) => b.visitDate.compareTo(a.visitDate));
  }

  Visit? getVisit(String id) {
    return _realm.find<Visit>(id);
  }

  // Diagnosis operations
  Future<void> createDiagnosis(Diagnosis diagnosis) async {
    _realm.write(() {
      _realm.add(diagnosis);
    });
  }

  List<Diagnosis> getVisitDiagnoses(String visitId) {
    return _realm.all<Diagnosis>()
        .where((diagnosis) => diagnosis.visitId == visitId)
        .toList();
  }

  // Treatment operations
  Future<void> createTreatment(Treatment treatment) async {
    _realm.write(() {
      _realm.add(treatment);
    });
  }

  List<Treatment> getVisitTreatments(String visitId) {
    return _realm.all<Treatment>()
        .where((treatment) => treatment.visitId == visitId)
        .toList();
  }

  // Sync operations
  List<Patient> getUnsyncedPatients() {
    return _realm.all<Patient>()
        .where((patient) => !patient.isSynced)
        .toList();
  }

  List<Visit> getUnsyncedVisits() {
    return _realm.all<Visit>()
        .where((visit) => !visit.isSynced)
        .toList();
  }

  Future<void> markAsSynced(String id, String syncId, Type type) async {
    _realm.write(() {
      if (type == Patient) {
        final patient = _realm.find<Patient>(id);
        if (patient != null) {
          patient.isSynced = true;
          patient.syncId = syncId;
        }
      } else if (type == Visit) {
        final visit = _realm.find<Visit>(id);
        if (visit != null) {
          visit.isSynced = true;
          visit.syncId = syncId;
        }
      }
    });
  }

  // User operations
  Future<void> createUser(app_user.AppUser user) async {
    try {
      _realm.write(() {
        _realm.add(user);
      });
    } catch (e) {
      debugPrint('Error creating user: $e');
      rethrow;
    }
  }

  app_user.AppUser? getUserByEmail(String email) {
    try {
      return _realm.all<app_user.AppUser>().query('email == \$0', [email]).firstOrNull;
    } catch (e) {
      debugPrint('Error getting user by email: $e');
      return null;
    }
  }

  app_user.AppUser? getUser(String id) {
    try {
      return _realm.find<app_user.AppUser>(id);
    } catch (e) {
      debugPrint('Error getting user $id: $e');
      return null;
    }
  }
}