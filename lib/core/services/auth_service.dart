import 'package:flutter/foundation.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import '../models/user.dart' as app_user;
import 'database_service.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final DatabaseService _databaseService = DatabaseService();
  app_user.AppUser? _currentUser;

  app_user.AppUser? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  
  String? get currentUserRole => _currentUser?.role;
  bool get isProvider => _currentUser?.isProvider ?? false;
  bool get isPatient => _currentUser?.isPatient ?? false;
  bool get isAdmin => _currentUser?.isAdmin ?? false;
  bool get isFamilyMember => _currentUser?.isFamilyMember ?? false;

  // For demo purposes - in production, this would connect to a real auth system
  Future<AuthResult> login(String email, String password) async {
    try {
      // Hash the password
      final hashedPassword = _hashPassword(password);
      
      // Find user by email and password
      final user = await _findUserByCredentials(email, hashedPassword);
      
      if (user != null && user.isActive) {
        _currentUser = user;
        await _updateLastLogin(user);
        return AuthResult(success: true, user: user);
      } else {
        return AuthResult(
          success: false, 
          error: 'Invalid email or password'
        );
      }
    } catch (e) {
      debugPrint('Login error: $e');
      return AuthResult(
        success: false, 
        error: 'Login failed: ${e.toString()}'
      );
    }
  }

  Future<AuthResult> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String role,
    String? phoneNumber,
    String? licenseNumber,
    String? specialization,
  }) async {
    try {
      // Check if user already exists
      final existingUser = await _findUserByEmail(email);
      if (existingUser != null) {
        return AuthResult(
          success: false, 
          error: 'User with this email already exists'
        );
      }

      // Create new user
      final user = app_user.AppUser(
        DateTime.now().millisecondsSinceEpoch.toString(),
        email,
        firstName,
        lastName,
        role,
        _hashPassword(password),
        DateTime.now(),
        true,
        DateTime.now(),
        DateTime.now(),
        false,
        phoneNumber: phoneNumber,
        licenseNumber: licenseNumber,
        specialization: specialization,
      );

      await _databaseService.createUser(user);
      _currentUser = user;
      
      return AuthResult(success: true, user: user);
    } catch (e) {
      debugPrint('Registration error: $e');
      return AuthResult(
        success: false, 
        error: 'Registration failed: ${e.toString()}'
      );
    }
  }

  Future<void> logout() async {
    _currentUser = null;
  }

  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<app_user.AppUser?> _findUserByCredentials(String email, String hashedPassword) async {
    // This would be implemented in DatabaseService
    // For now, return null - will be implemented when we add user management
    return null;
  }

  Future<app_user.AppUser?> _findUserByEmail(String email) async {
    // This would be implemented in DatabaseService
    return null;
  }

  Future<void> _updateLastLogin(app_user.AppUser user) async {
    // Update last login timestamp
    // This would be implemented in DatabaseService
  }

  // Demo login for development
  Future<AuthResult> demoLogin(String role) async {
    final user = app_user.AppUser(
      'demo_$role',
      'demo@$role.com',
      'Demo',
      role.toUpperCase(),
      role,
      'demo_hash',
      DateTime.now(),
      true,
      DateTime.now(),
      DateTime.now(),
      false,
      licenseNumber: role == 'provider' ? 'LIC123456' : null,
      specialization: role == 'provider' ? 'General Practice' : null,
    );
    
    _currentUser = user;
    return AuthResult(success: true, user: user);
  }
}

class AuthResult {
  final bool success;
  final app_user.AppUser? user;
  final String? error;

  AuthResult({
    required this.success,
    this.user,
    this.error,
  });
}