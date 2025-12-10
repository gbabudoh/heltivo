import 'package:realm/realm.dart';

part 'visit.realm.dart';

@RealmModel()
class _Visit {
  @PrimaryKey()
  late String id;
  
  late String patientId;
  late DateTime visitDate;
  late String chiefComplaint;
  late String? historyOfPresentIllness;
  late String? physicalExamination;
  
  // Vital Signs
  late double? temperature; // Celsius
  late int? systolicBP;
  late int? diastolicBP;
  late int? heartRate;
  late int? respiratoryRate;
  late double? weight; // kg
  late double? height; // cm
  
  // Assessment and Plan
  late String? assessment;
  late String? plan;
  late String? notes;
  
  // Provider Information
  late String providerId;
  late String providerName;
  
  // Metadata
  late DateTime createdAt;
  late DateTime updatedAt;
  late bool isSynced;
  late String? syncId;
  
  // Computed BMI
  double? get bmi {
    if (weight != null && height != null && height! > 0) {
      final heightInMeters = height! / 100;
      return weight! / (heightInMeters * heightInMeters);
    }
    return null;
  }
}