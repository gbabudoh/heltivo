// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diagnosis.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class Diagnosis extends _Diagnosis
    with RealmEntity, RealmObjectBase, RealmObject {
  Diagnosis(
    String id,
    String visitId,
    String patientId,
    String diagnosisCode,
    String diagnosisName,
    String type,
    String status,
    DateTime createdAt,
    DateTime updatedAt,
    bool isSynced, {
    String? description,
    String? syncId,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'visitId', visitId);
    RealmObjectBase.set(this, 'patientId', patientId);
    RealmObjectBase.set(this, 'diagnosisCode', diagnosisCode);
    RealmObjectBase.set(this, 'diagnosisName', diagnosisName);
    RealmObjectBase.set(this, 'description', description);
    RealmObjectBase.set(this, 'type', type);
    RealmObjectBase.set(this, 'status', status);
    RealmObjectBase.set(this, 'createdAt', createdAt);
    RealmObjectBase.set(this, 'updatedAt', updatedAt);
    RealmObjectBase.set(this, 'isSynced', isSynced);
    RealmObjectBase.set(this, 'syncId', syncId);
  }

  Diagnosis._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get visitId => RealmObjectBase.get<String>(this, 'visitId') as String;
  @override
  set visitId(String value) => RealmObjectBase.set(this, 'visitId', value);

  @override
  String get patientId =>
      RealmObjectBase.get<String>(this, 'patientId') as String;
  @override
  set patientId(String value) => RealmObjectBase.set(this, 'patientId', value);

  @override
  String get diagnosisCode =>
      RealmObjectBase.get<String>(this, 'diagnosisCode') as String;
  @override
  set diagnosisCode(String value) =>
      RealmObjectBase.set(this, 'diagnosisCode', value);

  @override
  String get diagnosisName =>
      RealmObjectBase.get<String>(this, 'diagnosisName') as String;
  @override
  set diagnosisName(String value) =>
      RealmObjectBase.set(this, 'diagnosisName', value);

  @override
  String? get description =>
      RealmObjectBase.get<String>(this, 'description') as String?;
  @override
  set description(String? value) =>
      RealmObjectBase.set(this, 'description', value);

  @override
  String get type => RealmObjectBase.get<String>(this, 'type') as String;
  @override
  set type(String value) => RealmObjectBase.set(this, 'type', value);

  @override
  String get status => RealmObjectBase.get<String>(this, 'status') as String;
  @override
  set status(String value) => RealmObjectBase.set(this, 'status', value);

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
  Stream<RealmObjectChanges<Diagnosis>> get changes =>
      RealmObjectBase.getChanges<Diagnosis>(this);

  @override
  Stream<RealmObjectChanges<Diagnosis>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<Diagnosis>(this, keyPaths);

  @override
  Diagnosis freeze() => RealmObjectBase.freezeObject<Diagnosis>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'visitId': visitId.toEJson(),
      'patientId': patientId.toEJson(),
      'diagnosisCode': diagnosisCode.toEJson(),
      'diagnosisName': diagnosisName.toEJson(),
      'description': description.toEJson(),
      'type': type.toEJson(),
      'status': status.toEJson(),
      'createdAt': createdAt.toEJson(),
      'updatedAt': updatedAt.toEJson(),
      'isSynced': isSynced.toEJson(),
      'syncId': syncId.toEJson(),
    };
  }

  static EJsonValue _toEJson(Diagnosis value) => value.toEJson();
  static Diagnosis _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'visitId': EJsonValue visitId,
        'patientId': EJsonValue patientId,
        'diagnosisCode': EJsonValue diagnosisCode,
        'diagnosisName': EJsonValue diagnosisName,
        'type': EJsonValue type,
        'status': EJsonValue status,
        'createdAt': EJsonValue createdAt,
        'updatedAt': EJsonValue updatedAt,
        'isSynced': EJsonValue isSynced,
      } =>
        Diagnosis(
          fromEJson(id),
          fromEJson(visitId),
          fromEJson(patientId),
          fromEJson(diagnosisCode),
          fromEJson(diagnosisName),
          fromEJson(type),
          fromEJson(status),
          fromEJson(createdAt),
          fromEJson(updatedAt),
          fromEJson(isSynced),
          description: fromEJson(ejson['description']),
          syncId: fromEJson(ejson['syncId']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(Diagnosis._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, Diagnosis, 'Diagnosis', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('visitId', RealmPropertyType.string),
      SchemaProperty('patientId', RealmPropertyType.string),
      SchemaProperty('diagnosisCode', RealmPropertyType.string),
      SchemaProperty('diagnosisName', RealmPropertyType.string),
      SchemaProperty('description', RealmPropertyType.string, optional: true),
      SchemaProperty('type', RealmPropertyType.string),
      SchemaProperty('status', RealmPropertyType.string),
      SchemaProperty('createdAt', RealmPropertyType.timestamp),
      SchemaProperty('updatedAt', RealmPropertyType.timestamp),
      SchemaProperty('isSynced', RealmPropertyType.bool),
      SchemaProperty('syncId', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
