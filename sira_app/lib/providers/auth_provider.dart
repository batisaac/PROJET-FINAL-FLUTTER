import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  bool _isLoading = false;
  bool _isLoggedIn = false;
  String? _phone;
  String? _otpSent;
  Map<String, dynamic>? _user;
  List<String> _roles = ['acheteur'];
  String _roleActif = 'acheteur';

  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  String? get phone => _phone;
  String? get otpSent => _otpSent;
  Map<String, dynamic>? get user => _user;
  String get userName => _user?['nom'] as String? ?? 'Utilisateur';
  String get userPhone => _user?['telephone'] as String? ?? '';
  String get userEmail => _user?['email'] as String? ?? '';
  String get userRole => _roleActif;
  bool get isAdmin => _roles.contains('admin');
  List<String> get roles => _roles;
  String get roleActif => _roleActif;
  bool get hasMultipleRoles => _roles.length > 1;
  int? get userId => _user?['id'] as int?;

  void setRoleActif(String role) {
    if (!_roles.contains(role)) return;
    _roleActif = role;
    notifyListeners();
  }

  Future<bool> sendOtp(String phone) async {
    _isLoading = true;
    _phone = phone;
    notifyListeners();

    final result = await _api.login(phone);

    _isLoading = false;
    if (result['success'] == true) {
      _otpSent = result['otp_simule'] as String?;
      notifyListeners();
      return true;
    }
    notifyListeners();
    return false;
  }

  Future<bool> verifyOtp(String otp) async {
    _isLoading = true;
    notifyListeners();

    final result = await _api.verifyOtp(_phone ?? '', otp);

    _isLoading = false;
    if (result['success'] == true) {
      _isLoggedIn = true;
      _user = result['user'] as Map<String, dynamic>?;
      _roles = (_user?['roles'] as List<dynamic>?)?.cast<String>() ?? ['acheteur'];
      _roleActif = _roles.contains('acheteur') ? 'acheteur' : _roles.first;
      notifyListeners();
      return true;
    }
    notifyListeners();
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    _phone = null;
    _otpSent = null;
    _user = null;
    _roles = ['acheteur'];
    _roleActif = 'acheteur';
    notifyListeners();
  }
}
