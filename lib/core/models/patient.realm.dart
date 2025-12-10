// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patient.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class Patient extends _Patient with RealmEntity, RealmObjectBase, RealmObject {
  Patient(
    String id,
    String firstName,
    String lastName,
    DateTime dateOfBirth,
    String gender,
    DateTime createdAt,
    DateTime updatedAt,
    bool isSynced, {
    String? phoneNumber,
    String? address,
    String? emergencyContact,
    String? emergencyContactPhone,
    String? bloodType,
    String? allergies,
    String? chronicConditions,
    String? syncId,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'firstName', firstName);
    RealmObjectBase.set(this, 'lastName', lastName);
    RealmObjectBase.set(this, 'dateOfBirth', dateOfBirth);
    RealmObjectBase.set(this, 'gender', gender);
    RealmObjectBase.set(this, 'phoneNumber', phoneNumber);
    RealmObjectBase.set(this, 'address', address);
    RealmObjectBase.set(this, 'emergencyContact', emergencyContact);
    RealmObjectBase.set(this, 'emergencyContactPhone', emergencyContactPhone);
    RealmObjectBase.set(this, 'bloodType', bloodType);
    RealmObjectBase.set(this, 'allergies', allergies);
    RealmObjectBase.set(this, 'chronicConditions', chronicConditions);
    RealmObjectBase.set(this, 'createdAt', createdAt);
    RealmObjectBase.set(this, 'updatedAt', updatedAt);
    RealmObjectBase.set(this, 'isSynced', isSynced);
    RealmObjectBase.set(this, 'syncId', syncId);
  }

  Patient._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get firstName =>
      RealmObjectBase.get<String>(this, 'firstName') as String;
  @override
  set firstName(String value) => RealmObjectBase.set(this, 'firstName', value);

  @override
  String get lastName =>
      RealmObjectBase.get<String>(this, 'lastName') as String;
  @override
  set lastName(String value) => RealmObjectBase.set(this, 'lastName', value);

  @override
  DateTime get dateOfBirth =>
      RealmObjectBase.get<DateTime>(this, 'dateOfBirth') as DateTime;
  @override
  set dateOfBirth(DateTime value) =>
      RealmObjectBase.set(this, 'dateOfBirth', value);

  @override
  String get gender => RealmObjectBase.get<String>(this, 'gender') as String;
  @override
  set gender(String value) => RealmObjectBase.set(this, 'gender', value);

  @override
  String? get phoneNumber =>
      RealmObjectBase.get<String>(this, 'phoneNumber') as String?;
  @override
  set phoneNumber(String? value) =>
      RealmObjectBase.set(this, 'phoneNumber', value);

  @override
  String? get address =>
      RealmObjectBase.get<String>(this, 'address') as String?;
  @override
  set address(String? value) => RealmObjectBase.set(this, 'address', value);

  @override
  String? get emergencyContact =>
      RealmObjectBase.get<String>(this, 'emergencyContact') as String?;
  @override
  set emergencyContact(String? value) =>
      RealmObjectBase.set(this, 'emergencyContact', value);

  @override
  String? get emergencyContactPhone =>
      RealmObjectBase.get<String>(this, 'emergencyContactPhone') as String?;
  @override
  set emergencyContactPhone(String? value) =>
      RealmObjectBase.set(this, 'emergencyContactPhone', value);

  @override
  String? get bloodType =>
      RealmObjectBase.get<String>(this, 'bloodType') as String?;
  @override
  set bloodType(String? value) => RealmObjectBase.set(this, 'bloodType', value);

  @override
  String? get allergies =>
      RealmObjectBase.get<String>(this, 'allergies') as String?;
  @override
  set allergies(String? value) => RealmObjectBase.set(this, 'allergies', value);

  @override
  String? get chronicConditions =>
      RealmObjectBase.get<String>(this, 'chronicConditions') as String?;
  @override
  set chronicConditions(String? value) =>
      RealmObjectBase.set(this, 'chronicConditions', value);

  @override
  DateTime get createdAt =>
      RealmObjectBase.get<DateTime>(this, 'createdAt') as DateTime;
  @override
  set createdAt(DateTime value) =>
      RealmObjectBase.set(this, 'createdAt', value);

  @override
  DateTime get updatedAt =>
      RealmObjectBase.get<DateTime>(this, 'updatedAt') as DateTime;
  @override
  set updatedAt(DateTime value) =>
      RealmObjectBase.set(this, 'updatedAt', value);

  @override
  bool get isSynced => RealmObjectBase.get<bool>(this, 'isSynced') as bool;
  @override
  set isSynced(bool value) => RealmObjectBase.set(this, 'isSynced', value);

  @override
  String? get syncId => RealmObjectBase.get<String>(this, 'syncId') as String?;
  @override
  set syncId(String? value) => RealmObjectBase.set(this, 'syncId', value);

  @override
  Stream<RealmObjectChanges<Patient>> get changes =>
      RealmObjectBase.getChanges<Patient>(this);

  @override
  Stream<RealmObjectChanges<Patient>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<Patient>(this, keyPaths);

  @override
  Patient freeze() => RealmObjectBase.freezeObject<Patient>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'firstName': firstName.toEJson(),
      'lastName': lastName.toEJson(),
      'dateOfBirth': dateOfBirth.toEJson(),
      'gender': gender.toEJson(),
      'phoneNumber': phoneNumber.toEJson(),
      'address': address.toEJson(),
      'emergencyContact': emergencyContact.toEJson(),
      'emergencyContactPhone': emergencyContactPhone.toEJson(),
      'bloodType': bloodType.toEJson(),
      'allergies': allergies.toEJson(),
      'chronicConditions': chronicConditions.toEJson(),
      'createdAt': createdAt.toEJson(),
      'updatedAt': updatedAt.toEJson(),
      'isSynced': isSynced.toEJson(),
      'syncId': syncId.toEJson(),
    };
  }

  static EJsonValue _toEJson(Patient value) => value.toEJson();
  static Patient _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'firstName': EJsonValue firstName,
        'lastName': EJsonValue lastName,
        'dateOfBirth': EJsonValue dateOfBirth,
        'gender': EJsonValue gender,
        'createdAt': EJsonValue createdAt,
        'updatedAt': EJsonValue updatedAt,
        'isSynced': EJsonValue isSynced,
      } =>
        Patient(
          fromEJson(id),
          fromEJson(firstName),
          fromEJson(lastName),
          fromEJson(dateOfBirth),
          fromEJson(gender),
          fromEJson(createdAt),
          fromEJson(updatedAt),
          fromEJson(isSynced),
          phoneNumber: fromEJson(ejson['phoneNumber']),
          address: fromEJson(ejson['address']),
          emergencyContact: fromEJson(ejson['emergencyContact']),
          emergencyContactPhone: fromEJson(ejson['emergencyContactPhone']),
          bloodType: fromEJson(ejson['bloodType']),
          allergies: fromEJson(ejson['allergies']),
          chronicConditions: fromEJson(ejson['chronicConditions']),
          syncId: fromEJson(ejson['syncId']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(Patient._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, Patient, 'Patient', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('firstName', RealmPropertyType.string),
      SchemaProperty('lastName', RealmPropertyType.string),
      SchemaProperty('dateOfBirth', RealmPropertyType.timestamp),
      SchemaProperty('gender', RealmPropertyType.string),
      SchemaProperty('phoneNumber', RealmPropertyType.string, optional: true),
      SchemaProperty('address', RealmPropertyType.string, optional: true),
      SchemaProperty(
        'emergencyContact',
        RealmPropertyType.string,
        optional: true,
      ),
      SchemaProperty(
        'emergencyContactPhone',
        RealmPropertyType.string,
        optional: true,
      ),
      SchemaProperty('bloodType', RealmPropertyType.string, optional: true),
      SchemaProperty('allergies', RealmPropertyType.string, optional: true),
      SchemaProperty(
        'chronicConditions',
        RealmPropertyType.string,
        optional: true,
      ),
      SchemaProperty('createdAt', RealmPropertyType.timestamp),
      SchemaProperty('updatedAt', RealmPropertyType.timestamp),
      SchemaProperty('isSynced', RealmPropertyType.bool),
      SchemaProperty('syncId', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
