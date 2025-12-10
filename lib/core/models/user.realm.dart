// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class AppUser extends _AppUser with RealmEntity, RealmObjectBase, RealmObject {
  AppUser(
    String id,
    String email,
    String firstName,
    String lastName,
    String role,
    String passwordHash,
    DateTime lastLogin,
    bool isActive,
    DateTime createdAt,
    DateTime updatedAt,
    bool isSynced, {
    String? phoneNumber,
    String? profilePicture,
    String? licenseNumber,
    String? specialization,
    String? clinicId,
    String? patientId,
    String? primaryProviderId,
    String? linkedPatientId,
    String? relationship,
    String? syncId,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'email', email);
    RealmObjectBase.set(this, 'firstName', firstName);
    RealmObjectBase.set(this, 'lastName', lastName);
    RealmObjectBase.set(this, 'role', role);
    RealmObjectBase.set(this, 'phoneNumber', phoneNumber);
    RealmObjectBase.set(this, 'profilePicture', profilePicture);
    RealmObjectBase.set(this, 'licenseNumber', licenseNumber);
    RealmObjectBase.set(this, 'specialization', specialization);
    RealmObjectBase.set(this, 'clinicId', clinicId);
    RealmObjectBase.set(this, 'patientId', patientId);
    RealmObjectBase.set(this, 'primaryProviderId', primaryProviderId);
    RealmObjectBase.set(this, 'linkedPatientId', linkedPatientId);
    RealmObjectBase.set(this, 'relationship', relationship);
    RealmObjectBase.set(this, 'passwordHash', passwordHash);
    RealmObjectBase.set(this, 'lastLogin', lastLogin);
    RealmObjectBase.set(this, 'isActive', isActive);
    RealmObjectBase.set(this, 'createdAt', createdAt);
    RealmObjectBase.set(this, 'updatedAt', updatedAt);
    RealmObjectBase.set(this, 'isSynced', isSynced);
    RealmObjectBase.set(this, 'syncId', syncId);
  }

  AppUser._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get email => RealmObjectBase.get<String>(this, 'email') as String;
  @override
  set email(String value) => RealmObjectBase.set(this, 'email', value);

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
  String get role => RealmObjectBase.get<String>(this, 'role') as String;
  @override
  set role(String value) => RealmObjectBase.set(this, 'role', value);

  @override
  String? get phoneNumber =>
      RealmObjectBase.get<String>(this, 'phoneNumber') as String?;
  @override
  set phoneNumber(String? value) =>
      RealmObjectBase.set(this, 'phoneNumber', value);

  @override
  String? get profilePicture =>
      RealmObjectBase.get<String>(this, 'profilePicture') as String?;
  @override
  set profilePicture(String? value) =>
      RealmObjectBase.set(this, 'profilePicture', value);

  @override
  String? get licenseNumber =>
      RealmObjectBase.get<String>(this, 'licenseNumber') as String?;
  @override
  set licenseNumber(String? value) =>
      RealmObjectBase.set(this, 'licenseNumber', value);

  @override
  String? get specialization =>
      RealmObjectBase.get<String>(this, 'specialization') as String?;
  @override
  set specialization(String? value) =>
      RealmObjectBase.set(this, 'specialization', value);

  @override
  String? get clinicId =>
      RealmObjectBase.get<String>(this, 'clinicId') as String?;
  @override
  set clinicId(String? value) => RealmObjectBase.set(this, 'clinicId', value);

  @override
  String? get patientId =>
      RealmObjectBase.get<String>(this, 'patientId') as String?;
  @override
  set patientId(String? value) => RealmObjectBase.set(this, 'patientId', value);

  @override
  String? get primaryProviderId =>
      RealmObjectBase.get<String>(this, 'primaryProviderId') as String?;
  @override
  set primaryProviderId(String? value) =>
      RealmObjectBase.set(this, 'primaryProviderId', value);

  @override
  String? get linkedPatientId =>
      RealmObjectBase.get<String>(this, 'linkedPatientId') as String?;
  @override
  set linkedPatientId(String? value) =>
      RealmObjectBase.set(this, 'linkedPatientId', value);

  @override
  String? get relationship =>
      RealmObjectBase.get<String>(this, 'relationship') as String?;
  @override
  set relationship(String? value) =>
      RealmObjectBase.set(this, 'relationship', value);

  @override
  String get passwordHash =>
      RealmObjectBase.get<String>(this, 'passwordHash') as String;
  @override
  set passwordHash(String value) =>
      RealmObjectBase.set(this, 'passwordHash', value);

  @override
  DateTime get lastLogin =>
      RealmObjectBase.get<DateTime>(this, 'lastLogin') as DateTime;
  @override
  set lastLogin(DateTime value) =>
      RealmObjectBase.set(this, 'lastLogin', value);

  @override
  bool get isActive => RealmObjectBase.get<bool>(this, 'isActive') as bool;
  @override
  set isActive(bool value) => RealmObjectBase.set(this, 'isActive', value);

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
  Stream<RealmObjectChanges<AppUser>> get changes =>
      RealmObjectBase.getChanges<AppUser>(this);

  @override
  Stream<RealmObjectChanges<AppUser>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<AppUser>(this, keyPaths);

  @override
  AppUser freeze() => RealmObjectBase.freezeObject<AppUser>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'email': email.toEJson(),
      'firstName': firstName.toEJson(),
      'lastName': lastName.toEJson(),
      'role': role.toEJson(),
      'phoneNumber': phoneNumber.toEJson(),
      'profilePicture': profilePicture.toEJson(),
      'licenseNumber': licenseNumber.toEJson(),
      'specialization': specialization.toEJson(),
      'clinicId': clinicId.toEJson(),
      'patientId': patientId.toEJson(),
      'primaryProviderId': primaryProviderId.toEJson(),
      'linkedPatientId': linkedPatientId.toEJson(),
      'relationship': relationship.toEJson(),
      'passwordHash': passwordHash.toEJson(),
      'lastLogin': lastLogin.toEJson(),
      'isActive': isActive.toEJson(),
      'createdAt': createdAt.toEJson(),
      'updatedAt': updatedAt.toEJson(),
      'isSynced': isSynced.toEJson(),
      'syncId': syncId.toEJson(),
    };
  }

  static EJsonValue _toEJson(AppUser value) => value.toEJson();
  static AppUser _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'email': EJsonValue email,
        'firstName': EJsonValue firstName,
        'lastName': EJsonValue lastName,
        'role': EJsonValue role,
        'passwordHash': EJsonValue passwordHash,
        'lastLogin': EJsonValue lastLogin,
        'isActive': EJsonValue isActive,
        'createdAt': EJsonValue createdAt,
        'updatedAt': EJsonValue updatedAt,
        'isSynced': EJsonValue isSynced,
      } =>
        AppUser(
          fromEJson(id),
          fromEJson(email),
          fromEJson(firstName),
          fromEJson(lastName),
          fromEJson(role),
          fromEJson(passwordHash),
          fromEJson(lastLogin),
          fromEJson(isActive),
          fromEJson(createdAt),
          fromEJson(updatedAt),
          fromEJson(isSynced),
          phoneNumber: fromEJson(ejson['phoneNumber']),
          profilePicture: fromEJson(ejson['profilePicture']),
          licenseNumber: fromEJson(ejson['licenseNumber']),
          specialization: fromEJson(ejson['specialization']),
          clinicId: fromEJson(ejson['clinicId']),
          patientId: fromEJson(ejson['patientId']),
          primaryProviderId: fromEJson(ejson['primaryProviderId']),
          linkedPatientId: fromEJson(ejson['linkedPatientId']),
          relationship: fromEJson(ejson['relationship']),
          syncId: fromEJson(ejson['syncId']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(AppUser._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, AppUser, 'AppUser', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('email', RealmPropertyType.string),
      SchemaProperty('firstName', RealmPropertyType.string),
      SchemaProperty('lastName', RealmPropertyType.string),
      SchemaProperty('role', RealmPropertyType.string),
      SchemaProperty('phoneNumber', RealmPropertyType.string, optional: true),
      SchemaProperty(
        'profilePicture',
        RealmPropertyType.string,
        optional: true,
      ),
      SchemaProperty('licenseNumber', RealmPropertyType.string, optional: true),
      SchemaProperty(
        'specialization',
        RealmPropertyType.string,
        optional: true,
      ),
      SchemaProperty('clinicId', RealmPropertyType.string, optional: true),
      SchemaProperty('patientId', RealmPropertyType.string, optional: true),
      SchemaProperty(
        'primaryProviderId',
        RealmPropertyType.string,
        optional: true,
      ),
      SchemaProperty(
        'linkedPatientId',
        RealmPropertyType.string,
        optional: true,
      ),
      SchemaProperty('relationship', RealmPropertyType.string, optional: true),
      SchemaProperty('passwordHash', RealmPropertyType.string),
      SchemaProperty('lastLogin', RealmPropertyType.timestamp),
      SchemaProperty('isActive', RealmPropertyType.bool),
      SchemaProperty('createdAt', RealmPropertyType.timestamp),
      SchemaProperty('updatedAt', RealmPropertyType.timestamp),
      SchemaProperty('isSynced', RealmPropertyType.bool),
      SchemaProperty('syncId', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
