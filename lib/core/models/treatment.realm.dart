// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'treatment.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class Treatment extends _Treatment
    with RealmEntity, RealmObjectBase, RealmObject {
  Treatment(
    String id,
    String visitId,
    String patientId,
    String type,
    String status,
    DateTime createdAt,
    DateTime updatedAt,
    bool isSynced, {
    String? medicationName,
    String? dosage,
    String? frequency,
    String? duration,
    String? instructions,
    String? procedureName,
    String? procedureNotes,
    String? notes,
    DateTime? startDate,
    DateTime? endDate,
    String? syncId,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'visitId', visitId);
    RealmObjectBase.set(this, 'patientId', patientId);
    RealmObjectBase.set(this, 'type', type);
    RealmObjectBase.set(this, 'medicationName', medicationName);
    RealmObjectBase.set(this, 'dosage', dosage);
    RealmObjectBase.set(this, 'frequency', frequency);
    RealmObjectBase.set(this, 'duration', duration);
    RealmObjectBase.set(this, 'instructions', instructions);
    RealmObjectBase.set(this, 'procedureName', procedureName);
    RealmObjectBase.set(this, 'procedureNotes', procedureNotes);
    RealmObjectBase.set(this, 'notes', notes);
    RealmObjectBase.set(this, 'startDate', startDate);
    RealmObjectBase.set(this, 'endDate', endDate);
    RealmObjectBase.set(this, 'status', status);
    RealmObjectBase.set(this, 'createdAt', createdAt);
    RealmObjectBase.set(this, 'updatedAt', updatedAt);
    RealmObjectBase.set(this, 'isSynced', isSynced);
    RealmObjectBase.set(this, 'syncId', syncId);
  }

  Treatment._();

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
  String get type => RealmObjectBase.get<String>(this, 'type') as String;
  @override
  set type(String value) => RealmObjectBase.set(this, 'type', value);

  @override
  String? get medicationName =>
      RealmObjectBase.get<String>(this, 'medicationName') as String?;
  @override
  set medicationName(String? value) =>
      RealmObjectBase.set(this, 'medicationName', value);

  @override
  String? get dosage => RealmObjectBase.get<String>(this, 'dosage') as String?;
  @override
  set dosage(String? value) => RealmObjectBase.set(this, 'dosage', value);

  @override
  String? get frequency =>
      RealmObjectBase.get<String>(this, 'frequency') as String?;
  @override
  set frequency(String? value) => RealmObjectBase.set(this, 'frequency', value);

  @override
  String? get duration =>
      RealmObjectBase.get<String>(this, 'duration') as String?;
  @override
  set duration(String? value) => RealmObjectBase.set(this, 'duration', value);

  @override
  String? get instructions =>
      RealmObjectBase.get<String>(this, 'instructions') as String?;
  @override
  set instructions(String? value) =>
      RealmObjectBase.set(this, 'instructions', value);

  @override
  String? get procedureName =>
      RealmObjectBase.get<String>(this, 'procedureName') as String?;
  @override
  set procedureName(String? value) =>
      RealmObjectBase.set(this, 'procedureName', value);

  @override
  String? get procedureNotes =>
      RealmObjectBase.get<String>(this, 'procedureNotes') as String?;
  @override
  set procedureNotes(String? value) =>
      RealmObjectBase.set(this, 'procedureNotes', value);

  @override
  String? get notes => RealmObjectBase.get<String>(this, 'notes') as String?;
  @override
  set notes(String? value) => RealmObjectBase.set(this, 'notes', value);

  @override
  DateTime? get startDate =>
      RealmObjectBase.get<DateTime>(this, 'startDate') as DateTime?;
  @override
  set startDate(DateTime? value) =>
      RealmObjectBase.set(this, 'startDate', value);

  @override
  DateTime? get endDate =>
      RealmObjectBase.get<DateTime>(this, 'endDate') as DateTime?;
  @override
  set endDate(DateTime? value) => RealmObjectBase.set(this, 'endDate', value);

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
  Stream<RealmObjectChanges<Treatment>> get changes =>
      RealmObjectBase.getChanges<Treatment>(this);

  @override
  Stream<RealmObjectChanges<Treatment>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<Treatment>(this, keyPaths);

  @override
  Treatment freeze() => RealmObjectBase.freezeObject<Treatment>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'visitId': visitId.toEJson(),
      'patientId': patientId.toEJson(),
      'type': type.toEJson(),
      'medicationName': medicationName.toEJson(),
      'dosage': dosage.toEJson(),
      'frequency': frequency.toEJson(),
      'duration': duration.toEJson(),
      'instructions': instructions.toEJson(),
      'procedureName': procedureName.toEJson(),
      'procedureNotes': procedureNotes.toEJson(),
      'notes': notes.toEJson(),
      'startDate': startDate.toEJson(),
      'endDate': endDate.toEJson(),
      'status': status.toEJson(),
      'createdAt': createdAt.toEJson(),
      'updatedAt': updatedAt.toEJson(),
      'isSynced': isSynced.toEJson(),
      'syncId': syncId.toEJson(),
    };
  }

  static EJsonValue _toEJson(Treatment value) => value.toEJson();
  static Treatment _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'visitId': EJsonValue visitId,
        'patientId': EJsonValue patientId,
        'type': EJsonValue type,
        'status': EJsonValue status,
        'createdAt': EJsonValue createdAt,
        'updatedAt': EJsonValue updatedAt,
        'isSynced': EJsonValue isSynced,
      } =>
        Treatment(
          fromEJson(id),
          fromEJson(visitId),
          fromEJson(patientId),
          fromEJson(type),
          fromEJson(status),
          fromEJson(createdAt),
          fromEJson(updatedAt),
          fromEJson(isSynced),
          medicationName: fromEJson(ejson['medicationName']),
          dosage: fromEJson(ejson['dosage']),
          frequency: fromEJson(ejson['frequency']),
          duration: fromEJson(ejson['duration']),
          instructions: fromEJson(ejson['instructions']),
          procedureName: fromEJson(ejson['procedureName']),
          procedureNotes: fromEJson(ejson['procedureNotes']),
          notes: fromEJson(ejson['notes']),
          startDate: fromEJson(ejson['startDate']),
          endDate: fromEJson(ejson['endDate']),
          syncId: fromEJson(ejson['syncId']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(Treatment._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, Treatment, 'Treatment', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('visitId', RealmPropertyType.string),
      SchemaProperty('patientId', RealmPropertyType.string),
      SchemaProperty('type', RealmPropertyType.string),
      SchemaProperty(
        'medicationName',
        RealmPropertyType.string,
        optional: true,
      ),
      SchemaProperty('dosage', RealmPropertyType.string, optional: true),
      SchemaProperty('frequency', RealmPropertyType.string, optional: true),
      SchemaProperty('duration', RealmPropertyType.string, optional: true),
      SchemaProperty('instructions', RealmPropertyType.string, optional: true),
      SchemaProperty('procedureName', RealmPropertyType.string, optional: true),
      SchemaProperty(
        'procedureNotes',
        RealmPropertyType.string,
        optional: true,
      ),
      SchemaProperty('notes', RealmPropertyType.string, optional: true),
      SchemaProperty('startDate', RealmPropertyType.timestamp, optional: true),
      SchemaProperty('endDate', RealmPropertyType.timestamp, optional: true),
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
