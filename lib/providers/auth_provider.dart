import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/data_service.dart';
import '../services/mock_data.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _currentUser != null;

  void initialize() {
    MockData.initialize();
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    final user = DataService.login(email, password);
    if (user != null) {
      _currentUser = user;
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<User> register(String name, String email, String role) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));
    final user = DataService.register(name, email, role);
    _currentUser = user;

    _isLoading = false;
    notifyListeners();
    return user;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  void updateUser(User user) {
    DataService.updateUser(user);
    if (_currentUser?.id == user.id) {
      _currentUser = user;
    }
    notifyListeners();
  }
}
