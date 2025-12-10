class AppConstants {
  // App Information
  static const String appName = 'Heltivo';
  static const String appVersion = '1.0.0';
  
  // Database
  static const String databaseName = 'rural_emr.realm';
  
  // Sync Configuration
  static const int syncRetryAttempts = 3;
  static const Duration syncTimeout = Duration(seconds: 30);
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 8.0;
  
  // Date Formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
}