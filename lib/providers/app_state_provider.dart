import 'package:flutter/material.dart';
import '../models/user_role.dart';

class AppStateProvider extends ChangeNotifier {
  UserRole? _currentRole;
  bool _isLoading = false;

  UserRole? get currentRole => _currentRole;
  bool get isLoading => _isLoading;

  void setRole(UserRole role) {
    _currentRole = role;
    notifyListeners();
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void logout() {
    _currentRole = null;
    notifyListeners();
  }
}
