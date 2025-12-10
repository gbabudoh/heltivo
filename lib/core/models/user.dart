import 'package:realm/realm.dart';

part 'user.realm.dart';

enum UserRole {
  provider,
  patient,
  admin,
  familyMember,
}

@RealmModel()
class _AppUser {
  @PrimaryKey()
  late String id;
  
  late String email;
  late String firstName;
  late String lastName;
  late String role; // 'provider', 'patient', 'admin', 'familyMember'
  late String? phoneNumber;
  late String? profilePicture;
  
  // Provider-specific fields
  late String? licenseNumber;
  late String? specialization;
  late String? clinicId;
  
  // Patient-specific fields
  late String? patientId; // Links to Patient record
  late String? primaryProviderId;
  
  // Family member fields
  late String? linkedPatientId; // Patient they can access
  late String? relationship; // 'spouse', 'parent', 'child', etc.
  
  // Authentication
  late String passwordHash;
  late DateTime lastLogin;
  late bool isActive;
  
  // Metadata
  late DateTime createdAt;
  late DateTime updatedAt;
  late bool isSynced;
  late String? syncId;
  
  // Computed properties
  String get fullName => '$firstName $lastName';
  
  bool get isProvider => role == 'provider';
  bool get isPatient => role == 'patient';
  bool get isAdmin => role == 'admin';
  bool get isFamilyMember => role == 'familyMember';
}