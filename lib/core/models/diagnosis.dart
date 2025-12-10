import 'package:realm/realm.dart';

part 'diagnosis.realm.dart';

@RealmModel()
class _Diagnosis {
  @PrimaryKey()
  late String id;
  
  late String visitId;
  late String patientId;
  late String diagnosisCode; // ICD-10 or local coding system
  late String diagnosisName;
  late String? description;
  late String type; // 'primary', 'secondary', 'differential'
  late String status; // 'active', 'resolved', 'chronic'
  
  // Metadata
  late DateTime createdAt;
  late DateTime updatedAt;
  late bool isSynced;
  late String? syncId;
}