import 'package:realm/realm.dart';

part 'treatment.realm.dart';

@RealmModel()
class _Treatment {
  @PrimaryKey()
  late String id;
  
  late String visitId;
  late String patientId;
  late String type; // 'medication', 'procedure', 'therapy', 'referral'
  
  // Medication fields
  late String? medicationName;
  late String? dosage;
  late String? frequency;
  late String? duration;
  late String? instructions;
  
  // Procedure fields
  late String? procedureName;
  late String? procedureNotes;
  
  // General fields
  late String? notes;
  late DateTime? startDate;
  late DateTime? endDate;
  late String status; // 'prescribed', 'completed', 'discontinued'
  
  // Metadata
  late DateTime createdAt;
  late DateTime updatedAt;
  late bool isSynced;
  late String? syncId;
}