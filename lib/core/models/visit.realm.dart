// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class Visit extends _Visit with RealmEntity, RealmObjectBase, RealmObject {
  Visit(
    String id,
    String patientId,
    DateTime visitDate,
    String chiefComplaint,
    String providerId,
    String providerName,
    DateTime createdAt,
    DateTime updatedAt,
    bool isSynced, {
    String? historyOfPresentIllness,
    String? physicalExamination,
    double? temperature,
    int? systolicBP,
    int? diastolicBP,
    int? heartRate,
    int? respiratoryRate,
    double? weight,
    double? height,
    String? assessment,
    String? plan,
    String? notes,
    String? syncId,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'patientId', patientId);
    RealmObjectBase.set(this, 'visitDate', visitDate);
    RealmObjectBase.set(this, 'chiefComplaint', chiefComplaint);
    RealmObjectBase.set(
      this,
      'historyOfPresentIllness',
      historyOfPresentIllness,
    );
    RealmObjectBase.set(this, 'physicalExamination', physicalExamination);
    RealmObjectBase.set(this, 'temperature', temperature);
    RealmObjectBase.set(this, 'systolicBP', systolicBP);
    RealmObjectBase.set(this, 'diastolicBP', diastolicBP);
    RealmObjectBase.set(this, 'heartRate', heartRate);
    RealmObjectBase.set(this, 'respiratoryRate', respiratoryRate);
    RealmObjectBase.set(this, 'weight', weight);
    RealmObjectBase.set(this, 'height', height);
    RealmObjectBase.set(this, 'assessment', assessment);
    RealmObjectBase.set(this, 'plan', plan);
    RealmObjectBase.set(this, 'notes', notes);
    RealmObjectBase.set(this, 'providerId', providerId);
    RealmObjectBase.set(this, 'providerName', providerName);
    RealmObjectBase.set(this, 'createdAt', createdAt);
    RealmObjectBase.set(this, 'updatedAt', updatedAt);
    RealmObjectBase.set(this, 'isSynced', isSynced);
    RealmObjectBase.set(this, 'syncId', syncId);
  }

  Visit._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get patientId =>
      RealmObjectBase.get<String>(this, 'patientId') as String;
  @override
  set patientId(String value) => RealmObjectBase.set(this, 'patientId', value);

  @override
  DateTime get visitDate =>
      RealmObjectBase.get<DateTime>(this, 'visitDate') as DateTime;
  @override
  set visitDate(DateTime value) =>
      RealmObjectBase.set(this, 'visitDate', value);

  @override
  String get chiefComplaint =>
      RealmObjectBase.get<String>(this, 'chiefComplaint') as String;
  @override
  set chiefComplaint(String value) =>
      RealmObjectBase.set(this, 'chiefComplaint', value);

  @override
  String? get historyOfPresentIllness =>
      RealmObjectBase.get<String>(this, 'historyOfPresentIllness') as String?;
  @override
  set historyOfPresentIllness(String? value) =>
      RealmObjectBase.set(this, 'historyOfPresentIllness', value);

  @override
  String? get physicalExamination =>
      RealmObjectBase.get<String>(this, 'physicalExamination') as String?;
  @override
  set physicalExamination(String? value) =>
      RealmObjectBase.set(this, 'physicalExamination', value);

  @override
  double? get temperature =>
      RealmObjectBase.get<double>(this, 'temperature') as double?;
  @override
  set temperature(double? value) =>
      RealmObjectBase.set(this, 'temperature', value);

  @override
  int? get systolicBP => RealmObjectBase.get<int>(this, 'systolicBP') as int?;
  @override
  set systolicBP(int? value) => RealmObjectBase.set(this, 'systolicBP', value);

  @override
  int? get diastolicBP => RealmObjectBase.get<int>(this, 'diastolicBP') as int?;
  @override
  set diastolicBP(int? value) =>
      RealmObjectBase.set(this, 'diastolicBP', value);

  @override
  int? get heartRate => RealmObjectBase.get<int>(this, 'heartRate') as int?;
  @override
  set heartRate(int? value) => RealmObjectBase.set(this, 'heartRate', value);

  @override
  int? get respiratoryRate =>
      RealmObjectBase.get<int>(this, 'respiratoryRate') as int?;
  @override
  set respiratoryRate(int? value) =>
      RealmObjectBase.set(this, 'respiratoryRate', value);

  @override
  double? get weight => RealmObjectBase.get<double>(this, 'weight') as double?;
  @override
  set weight(double? value) => RealmObjectBase.set(this, 'weight', value);

  @override
  double? get height => RealmObjectBase.get<double>(this, 'height') as double?;
  @override
  set height(double? value) => RealmObjectBase.set(this, 'height', value);

  @override
  String? get assessment =>
      RealmObjectBase.get<String>(this, 'assessment') as String?;
  @override
  set assessment(String? value) =>
      RealmObjectBase.set(this, 'assessment', value);

  @override
  String? get plan => RealmObjectBase.get<String>(this, 'plan') as String?;
  @override
  set plan(String? value) => RealmObjectBase.set(this, 'plan', value);

  @override
  String? get notes => RealmObjectBase.get<String>(this, 'notes') as String?;
  @override
  set notes(String? value) => RealmObjectBase.set(this, 'notes', value);

  @override
  String get providerId =>
      RealmObjectBase.get<String>(this, 'providerId') as String;
  @override
  set providerId(String value) =>
      RealmObjectBase.set(this, 'providerId', value);

  @override
  String get providerName =>
      RealmObjectBase.get<String>(this, 'providerName') as String;
  @override
  set providerName(String value) =>
      RealmObjectBase.set(this, 'providerName', value);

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
  Stream<RealmObjectChanges<Visit>> get changes =>
      RealmObjectBase.getChanges<Visit>(this);

  @override
  Stream<RealmObjectChanges<Visit>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<Visit>(this, keyPaths);

  @override
  Visit freeze() => RealmObjectBase.freezeObject<Visit>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'patientId': patientId.toEJson(),
      'visitDate': visitDate.toEJson(),
      'chiefComplaint': chiefComplaint.toEJson(),
      'historyOfPresentIllness': historyOfPresentIllness.toEJson(),
      'physicalExamination': physicalExamination.toEJson(),
      'temperature': temperature.toEJson(),
      'systolicBP': systolicBP.toEJson(),
      'diastolicBP': diastolicBP.toEJson(),
      'heartRate': heartRate.toEJson(),
      'respiratoryRate': respiratoryRate.toEJson(),
      'weight': weight.toEJson(),
      'height': height.toEJson(),
      'assessment': assessment.toEJson(),
      'plan': plan.toEJson(),
      'notes': notes.toEJson(),
      'providerId': providerId.toEJson(),
      'providerName': providerName.toEJson(),
      'createdAt': createdAt.toEJson(),
      'updatedAt': updatedAt.toEJson(),
      'isSynced': isSynced.toEJson(),
      'syncId': syncId.toEJson(),
    };
  }

  static EJsonValue _toEJson(Visit value) => value.toEJson();
  static Visit _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'patientId': EJsonValue patientId,
        'visitDate': EJsonValue visitDate,
        'chiefComplaint': EJsonValue chiefComplaint,
        'providerId': EJsonValue providerId,
        'providerName': EJsonValue providerName,
        'createdAt': EJsonValue createdAt,
        'updatedAt': EJsonValue updatedAt,
        'isSynced': EJsonValue isSynced,
      } =>
        Visit(
          fromEJson(id),
          fromEJson(patientId),
          fromEJson(visitDate),
          fromEJson(chiefComplaint),
          fromEJson(providerId),
          fromEJson(providerName),
          fromEJson(createdAt),
          fromEJson(updatedAt),
          fromEJson(isSynced),
          historyOfPresentIllness: fromEJson(ejson['historyOfPresentIllness']),
          physicalExamination: fromEJson(ejson['physicalExamination']),
          temperature: fromEJson(ejson['temperature']),
          systolicBP: fromEJson(ejson['systolicBP']),
          diastolicBP: fromEJson(ejson['diastolicBP']),
          heartRate: fromEJson(ejson['heartRate']),
          respiratoryRate: fromEJson(ejson['respiratoryRate']),
          weight: fromEJson(ejson['weight']),
          height: fromEJson(ejson['height']),
          assessment: fromEJson(ejson['assessment']),
          plan: fromEJson(ejson['plan']),
          notes: fromEJson(ejson['notes']),
          syncId: fromEJson(ejson['syncId']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(Visit._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, Visit, 'Visit', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('patientId', RealmPropertyType.string),
      SchemaProperty('visitDate', RealmPropertyType.timestamp),
      SchemaProperty('chiefComplaint', RealmPropertyType.string),
      SchemaProperty(
        'historyOfPresentIllness',
        RealmPropertyType.string,
        optional: true,
      ),
      SchemaProperty(
        'physicalExamination',
        RealmPropertyType.string,
        optional: true,
      ),
      SchemaProperty('temperature', RealmPropertyType.double, optional: true),
      SchemaProperty('systolicBP', RealmPropertyType.int, optional: true),
      SchemaProperty('diastolicBP', RealmPropertyType.int, optional: true),
      SchemaProperty('heartRate', RealmPropertyType.int, optional: true),
      SchemaProperty('respiratoryRate', RealmPropertyType.int, optional: true),
      SchemaProperty('weight', RealmPropertyType.double, optional: true),
      SchemaProperty('height', RealmPropertyType.double, optional: true),
      SchemaProperty('assessment', RealmPropertyType.string, optional: true),
      SchemaProperty('plan', RealmPropertyType.string, optional: true),
      SchemaProperty('notes', RealmPropertyType.string, optional: true),
      SchemaProperty('providerId', RealmPropertyType.string),
      SchemaProperty('providerName', RealmPropertyType.string),
      SchemaProperty('createdAt', RealmPropertyType.timestamp),
      SchemaProperty('updatedAt', RealmPropertyType.timestamp),
      SchemaProperty('isSynced', RealmPropertyType.bool),
      SchemaProperty('syncId', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
