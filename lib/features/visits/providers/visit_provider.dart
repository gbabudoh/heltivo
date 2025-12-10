import 'package:flutter/foundation.dart';
import '../../../core/models/visit.dart';
import '../../../core/models/diagnosis.dart';
import '../../../core/models/treatment.dart';
import '../../../core/services/database_service.dart';

class VisitProvider with ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  
  List<Visit> _visits = [];
  Visit? _selectedVisit;
  List<Diagnosis> _visitDiagnoses = [];
  List<Treatment> _visitTreatments = [];
  bool _isLoading = false;

  List<Visit> get visits => _visits;
  Visit? get selectedVisit => _selectedVisit;
  List<Diagnosis> get visitDiagnoses => _visitDiagnoses;
  List<Treatment> get visitTreatments => _visitTreatments;
  bool get isLoading => _isLoading;

  Future<void> loadPatientVisits(String patientId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _visits = _databaseService.getPatientVisits(patientId);
    } catch (e) {
      debugPrint('Error loading visits: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createVisit(Visit visit) async {
    try {
      await _databaseService.createVisit(visit);
      await loadPatientVisits(visit.patientId);
    } catch (e) {
      debugPrint('Error creating visit: $e');
      rethrow;
    }
  }

  Future<void> updateVisit(Visit visit) async {
    try {
      await _databaseService.updateVisit(visit);
      await loadPatientVisits(visit.patientId);
    } catch (e) {
      debugPrint('Error updating visit: $e');
      rethrow;
    }
  }

  void selectVisit(Visit? visit) {
    _selectedVisit = visit;
    if (visit != null) {
      _loadVisitDetails(visit.id);
    } else {
      _visitDiagnoses = [];
      _visitTreatments = [];
    }
    notifyListeners();
  }

  void _loadVisitDetails(String visitId) {
    try {
      _visitDiagnoses = _databaseService.getVisitDiagnoses(visitId);
      _visitTreatments = _databaseService.getVisitTreatments(visitId);
    } catch (e) {
      debugPrint('Error loading visit details: $e');
    }
  }

  Future<void> addDiagnosis(Diagnosis diagnosis) async {
    try {
      await _databaseService.createDiagnosis(diagnosis);
      if (_selectedVisit != null) {
        _loadVisitDetails(_selectedVisit!.id);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error adding diagnosis: $e');
      rethrow;
    }
  }

  Future<void> addTreatment(Treatment treatment) async {
    try {
      await _databaseService.createTreatment(treatment);
      if (_selectedVisit != null) {
        _loadVisitDetails(_selectedVisit!.id);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error adding treatment: $e');
      rethrow;
    }
  }

  Visit? getVisit(String id) {
    return _databaseService.getVisit(id);
  }
}