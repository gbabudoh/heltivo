import 'package:realm/realm.dart';

part 'patient.realm.dart';

@RealmModel()
class _Patient {
  @PrimaryKey()
  late String id;
  
  late String firstName;
  late String lastName;
  late DateTime dateOfBirth;
  late String gender; // 'M', 'F', 'Other'
  late String? phoneNumber;
  late String? address;
  late String? emergencyContact;
  late String? emergencyContactPhone;
  late String? bloodType;
  late String? allergies;
  late String? chronicConditions;
  
  // Metadata
  late DateTime createdAt;
  late DateTime updatedAt;
  late bool isSynced;
  late String? syncId; // Server-side ID after sync
  
  // Computed properties
  String get fullName => '$firstName $lastName';
  
  int get age {
    final now = DateTime.now();
    int age = now.year - dateOfBirth.year;
    if (now.month < dateOfBirth.month || 
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }
    return age;
  }
}