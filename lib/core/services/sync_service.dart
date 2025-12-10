import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../models/patient.dart';
import '../models/visit.dart';
import 'database_service.dart';

class SyncService {
  static final SyncService _instance = SyncService._internal();
  factory SyncService() => _instance;
  SyncService._internal();

  final DatabaseService _databaseService = DatabaseService();
  final Connectivity _connectivity = Connectivity();

  // Configuration - these would typically come from app settings
  String? _serverUrl;
  String? _apiKey;

  void configure({required String serverUrl, required String apiKey}) {
    _serverUrl = serverUrl;
    _apiKey = apiKey;
  }

  Future<bool> isConnected() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    return !connectivityResult.contains(ConnectivityResult.none);
  }

  Future<SyncResult> syncData() async {
    if (!await isConnected()) {
      return SyncResult(
        success: false,
        message: 'No internet connection available',
      );
    }

    if (_serverUrl == null || _apiKey == null) {
      return SyncResult(
        success: false,
        message: 'Sync not configured. Please check server settings.',
      );
    }

    try {
      // Sync patients
      final unsyncedPatients = _databaseService.getUnsyncedPatients();
      int syncedPatients = 0;
      
      for (final Patient patient in unsyncedPatients) {
        final success = await _syncPatient(patient);
        if (success) syncedPatients++;
      }

      // Sync visits
      final unsyncedVisits = _databaseService.getUnsyncedVisits();
      int syncedVisits = 0;
      
      for (final Visit visit in unsyncedVisits) {
        final success = await _syncVisit(visit);
        if (success) syncedVisits++;
      }

      return SyncResult(
        success: true,
        message: 'Synced $syncedPatients patients and $syncedVisits visits',
        syncedPatients: syncedPatients,
        syncedVisits: syncedVisits,
      );
    } catch (e) {
      return SyncResult(
        success: false,
        message: 'Sync failed: ${e.toString()}',
      );
    }
  }

  Future<bool> _syncPatient(Patient patient) async {
    try {
      final response = await http.post(
        Uri.parse('$_serverUrl/api/patients'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'id': patient.id,
          'firstName': patient.firstName,
          'lastName': patient.lastName,
          'dateOfBirth': patient.dateOfBirth.toIso8601String(),
          'gender': patient.gender,
          'phoneNumber': patient.phoneNumber,
          'address': patient.address,
          'emergencyContact': patient.emergencyContact,
          'emergencyContactPhone': patient.emergencyContactPhone,
          'bloodType': patient.bloodType,
          'allergies': patient.allergies,
          'chronicConditions': patient.chronicConditions,
          'createdAt': patient.createdAt.toIso8601String(),
          'updatedAt': patient.updatedAt.toIso8601String(),
        }),
      ).timeout(AppConstants.syncTimeout);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        await _databaseService.markAsSynced(
          patient.id,
          responseData['id'] ?? patient.id,
          patient.runtimeType,
        );
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error syncing patient ${patient.id}: $e');
      return false;
    }
  }

  Future<bool> _syncVisit(Visit visit) async {
    try {
      final response = await http.post(
        Uri.parse('$_serverUrl/api/visits'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'id': visit.id,
          'patientId': visit.patientId,
          'visitDate': visit.visitDate.toIso8601String(),
          'chiefComplaint': visit.chiefComplaint,
          'historyOfPresentIllness': visit.historyOfPresentIllness,
          'physicalExamination': visit.physicalExamination,
          'temperature': visit.temperature,
          'systolicBP': visit.systolicBP,
          'diastolicBP': visit.diastolicBP,
          'heartRate': visit.heartRate,
          'respiratoryRate': visit.respiratoryRate,
          'weight': visit.weight,
          'height': visit.height,
          'assessment': visit.assessment,
          'plan': visit.plan,
          'notes': visit.notes,
          'providerId': visit.providerId,
          'providerName': visit.providerName,
          'createdAt': visit.createdAt.toIso8601String(),
          'updatedAt': visit.updatedAt.toIso8601String(),
        }),
      ).timeout(AppConstants.syncTimeout);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        await _databaseService.markAsSynced(
          visit.id,
          responseData['id'] ?? visit.id,
          visit.runtimeType,
        );
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error syncing visit ${visit.id}: $e');
      return false;
    }
  }
}

class SyncResult {
  final bool success;
  final String message;
  final int syncedPatients;
  final int syncedVisits;

  SyncResult({
    required this.success,
    required this.message,
    this.syncedPatients = 0,
    this.syncedVisits = 0,
  });
}