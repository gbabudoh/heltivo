import 'package:flutter/foundation.dart';
import '../../../core/models/patient.dart';
import '../../../core/models/visit.dart';
import '../../../core/models/diagnosis.dart';
import '../../../core/models/treatment.dart';
import '../../../core/services/database_service.dart';

class PatientPortalProvider extends ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  
  Patient? _linkedPatient;
  List<Visit> _visits = [];
  List<Diagnosis> _diagnoses = [];
  List<Treatment> _medications = [];
  List<Appointment> _appointments = [];
  bool _isLoading = false;
  String? _error;

  Patient? get linkedPatient => _linkedPatient;
  List<Visit> get visits => _visits;
  List<Diagnosis> get diagnoses => _diagnoses;
  List<Treatment> get medications => _medications;
  List<Appointment> get appointments => _appointments;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // For demo purposes, we'll link to the first patient or create a demo patient
  Future<void> initializePatientPortal() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Get all patients and link to the first one for demo
      final patients = _databaseService.getAllPatients();
      
      if (patients.isNotEmpty) {
        _linkedPatient = patients.first;
        await _loadPatientData();
      } else {
        // Create a demo patient for the portal
        await _createDemoPatient();
      }
    } catch (e) {
      _error = 'Failed to initialize patient portal: $e';
      debugPrint(_error);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _createDemoPatient() async {
    final demoPatient = Patient(
      'demo_patient_${DateTime.now().millisecondsSinceEpoch}',
      'Demo',
      'Patient',
      DateTime(1990, 5, 15),
      'Female',
      DateTime.now(),
      DateTime.now(),
      false,
      phoneNumber: '+1 555-0123',
      address: '123 Health Street, Medical City',
      emergencyContact: 'John Patient',
      emergencyContactPhone: '+1 555-0124',
      bloodType: 'O+',
      allergies: 'Penicillin',
      chronicConditions: 'None',
    );

    await _databaseService.createPatient(demoPatient);
    _linkedPatient = demoPatient;
    
    // Create some demo visits
    await _createDemoVisits();
    await _loadPatientData();
  }

  Future<void> _createDemoVisits() async {
    if (_linkedPatient == null) return;

    // Create a demo visit
    final visit = Visit(
      'demo_visit_${DateTime.now().millisecondsSinceEpoch}',
      _linkedPatient!.id,
      DateTime.now().subtract(const Duration(days: 7)),
      'Annual Checkup',
      'demo_provider',
      'Dr. Smith',
      DateTime.now().subtract(const Duration(days: 7)),
      DateTime.now().subtract(const Duration(days: 7)),
      false,
      historyOfPresentIllness: 'Patient presents for routine annual physical examination.',
      physicalExamination: 'General: Well-appearing, no acute distress. HEENT: Normal.',
      temperature: 36.8,
      systolicBP: 120,
      diastolicBP: 80,
      heartRate: 72,
      respiratoryRate: 16,
      weight: 65.0,
      height: 165.0,
      assessment: 'Healthy adult, routine checkup',
      plan: 'Continue current lifestyle. Follow up in 1 year.',
    );

    await _databaseService.createVisit(visit);

    // Create a demo diagnosis
    final diagnosis = Diagnosis(
      'demo_diag_${DateTime.now().millisecondsSinceEpoch}',
      visit.id,
      _linkedPatient!.id,
      'Z00.00',
      'General adult medical examination',
      'primary',
      'resolved',
      DateTime.now().subtract(const Duration(days: 7)),
      DateTime.now().subtract(const Duration(days: 7)),
      false,
    );

    await _databaseService.createDiagnosis(diagnosis);

    // Create a demo medication
    final medication = Treatment(
      'demo_med_${DateTime.now().millisecondsSinceEpoch}',
      visit.id,
      _linkedPatient!.id,
      'medication',
      'prescribed',
      DateTime.now().subtract(const Duration(days: 7)),
      DateTime.now().subtract(const Duration(days: 7)),
      false,
      medicationName: 'Vitamin D3',
      dosage: '1000 IU',
      frequency: 'Once daily',
      duration: '3 months',
      instructions: 'Take with food',
      startDate: DateTime.now().subtract(const Duration(days: 7)),
    );

    await _databaseService.createTreatment(medication);
  }

  Future<void> _loadPatientData() async {
    if (_linkedPatient == null) return;

    // Load visits
    _visits = _databaseService.getPatientVisits(_linkedPatient!.id);

    // Load all diagnoses from visits
    _diagnoses = [];
    for (final visit in _visits) {
      final visitDiagnoses = _databaseService.getVisitDiagnoses(visit.id);
      _diagnoses.addAll(visitDiagnoses);
    }

    // Load all medications from visits
    _medications = [];
    for (final visit in _visits) {
      final visitTreatments = _databaseService.getVisitTreatments(visit.id);
      _medications.addAll(visitTreatments.where((t) => t.type == 'medication'));
    }

    // Load demo appointments
    _appointments = _generateDemoAppointments();

    notifyListeners();
  }

  List<Appointment> _generateDemoAppointments() {
    return [
      Appointment(
        id: 'apt_1',
        patientId: _linkedPatient?.id ?? '',
        providerName: 'Dr. Sarah Johnson',
        specialty: 'General Practice',
        dateTime: DateTime.now().add(const Duration(days: 14)),
        status: 'scheduled',
        type: 'Follow-up',
        notes: 'Annual checkup follow-up',
      ),
      Appointment(
        id: 'apt_2',
        patientId: _linkedPatient?.id ?? '',
        providerName: 'Dr. Michael Chen',
        specialty: 'Cardiology',
        dateTime: DateTime.now().add(const Duration(days: 30)),
        status: 'scheduled',
        type: 'Consultation',
        notes: 'Heart health screening',
      ),
    ];
  }

  Future<void> refreshData() async {
    await _loadPatientData();
  }

  // Get active medications
  List<Treatment> get activeMedications {
    return _medications.where((m) => m.status == 'prescribed').toList();
  }

  // Get recent visits (last 6 months)
  List<Visit> get recentVisits {
    final sixMonthsAgo = DateTime.now().subtract(const Duration(days: 180));
    return _visits.where((v) => v.visitDate.isAfter(sixMonthsAgo)).toList();
  }

  // Get upcoming appointments
  List<Appointment> get upcomingAppointments {
    return _appointments
        .where((a) => a.dateTime.isAfter(DateTime.now()) && a.status == 'scheduled')
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  // Request new appointment
  Future<void> requestAppointment({
    required String providerName,
    required String specialty,
    required DateTime preferredDate,
    required String type,
    String? notes,
  }) async {
    final appointment = Appointment(
      id: 'apt_${DateTime.now().millisecondsSinceEpoch}',
      patientId: _linkedPatient?.id ?? '',
      providerName: providerName,
      specialty: specialty,
      dateTime: preferredDate,
      status: 'pending',
      type: type,
      notes: notes,
    );

    _appointments.add(appointment);
    notifyListeners();
  }

  // Cancel appointment
  Future<void> cancelAppointment(String appointmentId) async {
    final index = _appointments.indexWhere((a) => a.id == appointmentId);
    if (index != -1) {
      _appointments[index] = _appointments[index].copyWith(status: 'cancelled');
      notifyListeners();
    }
  }
}

// Appointment model (not persisted in Realm for demo)
class Appointment {
  final String id;
  final String patientId;
  final String providerName;
  final String specialty;
  final DateTime dateTime;
  final String status; // 'scheduled', 'pending', 'completed', 'cancelled'
  final String type; // 'Checkup', 'Follow-up', 'Consultation', etc.
  final String? notes;

  Appointment({
    required this.id,
    required this.patientId,
    required this.providerName,
    required this.specialty,
    required this.dateTime,
    required this.status,
    required this.type,
    this.notes,
  });

  Appointment copyWith({
    String? id,
    String? patientId,
    String? providerName,
    String? specialty,
    DateTime? dateTime,
    String? status,
    String? type,
    String? notes,
  }) {
    return Appointment(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      providerName: providerName ?? this.providerName,
      specialty: specialty ?? this.specialty,
      dateTime: dateTime ?? this.dateTime,
      status: status ?? this.status,
      type: type ?? this.type,
      notes: notes ?? this.notes,
    );
  }
}
