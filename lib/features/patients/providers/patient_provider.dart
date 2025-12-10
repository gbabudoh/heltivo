import 'package:flutter/foundation.dart';
import '../../../core/models/patient.dart';
import '../../../core/services/database_service.dart';

class PatientProvider with ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  
  List<Patient> _patients = [];
  List<Patient> _filteredPatients = [];
  Patient? _selectedPatient;
  bool _isLoading = false;
  String _searchQuery = '';

  List<Patient> get patients => _filteredPatients;
  Patient? get selectedPatient => _selectedPatient;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;

  Future<void> loadPatients() async {
    _isLoading = true;
    notifyListeners();

    try {
      _patients = _databaseService.getAllPatients();
      _applyFilter();
    } catch (e) {
      debugPrint('Error loading patients: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchPatients(String query) {
    _searchQuery = query;
    _applyFilter();
    notifyListeners();
  }

  void _applyFilter() {
    if (_searchQuery.isEmpty) {
      _filteredPatients = List.from(_patients);
    } else {
      _filteredPatients = _patients.where((patient) =>
          patient.firstName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          patient.lastName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (patient.phoneNumber?.contains(_searchQuery) ?? false)).toList();
    }
  }

  Future<void> createPatient(Patient patient) async {
    try {
      await _databaseService.createPatient(patient);
      await loadPatients();
    } catch (e) {
      debugPrint('Error creating patient: $e');
      rethrow;
    }
  }

  Future<void> updatePatient(Patient patient) async {
    try {
      await _databaseService.updatePatient(patient);
      await loadPatients();
    } catch (e) {
      debugPrint('Error updating patient: $e');
      rethrow;
    }
  }

  Future<void> deletePatient(String patientId) async {
    try {
      await _databaseService.deletePatient(patientId);
      await loadPatients();
    } catch (e) {
      debugPrint('Error deleting patient: $e');
      rethrow;
    }
  }

  void selectPatient(Patient? patient) {
    _selectedPatient = patient;
    notifyListeners();
  }

  Patient? getPatient(String id) {
    return _databaseService.getPatient(id);
  }
}