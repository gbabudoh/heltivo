import 'package:realm/realm.dart';
import '../models/patient.dart';
import '../models/diagnosis.dart';
import '../models/treatment.dart';
import '../models/visit.dart';
import '../models/user.dart' as app_user;

class RealmConfig {
  static Configuration get config {
    return Configuration.local([
      Patient.schema,
      Diagnosis.schema,
      Treatment.schema,
      Visit.schema,
      app_user.AppUser.schema,
    ]);
  }
  
  static Realm? _realm;
  
  static Realm get instance {
    _realm ??= Realm(config);
    return _realm!;
  }
  
  static void close() {
    _realm?.close();
    _realm = null;
  }
}