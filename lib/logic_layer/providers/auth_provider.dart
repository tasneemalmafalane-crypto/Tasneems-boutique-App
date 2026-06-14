import 'package:flutter/material.dart';
import '../../data_layer/models/user.dart';
import '../../data_layer/repositories/user_repository.dart';

class AuthProvider extends ChangeNotifier {
  final UserRepository _repository = UserRepository();

  User? _currentUser;
  bool _isLoading = false;
  String _errorMessage = '';

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _currentUser != null;
  String get errorMessage => _errorMessage;

  // login with email and password
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();
    // make sure fields are not empty before checking db
    if (email.isEmpty || password.isEmpty) {
      _errorMessage = 'Please fill in all fields';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    final user = await _repository.login(email, password);

    if (user != null) {
      _currentUser = user;
      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      _errorMessage = 'Invalid email or password';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // register a new account
  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    // basic empty field check
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      _errorMessage = 'Please fill in all fields';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    // enforce minimum password length
    if (password.length < 6) {
      _errorMessage = 'Password must be at least 6 characters';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    final result = await _repository.register(name, email, password);

    if (result == 'success') {
      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      // result holds the error message like Email already exists
      _errorMessage = result;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // logout and clear current user
  void logout() {
    _currentUser = null;
    _errorMessage = '';
    notifyListeners();
  }
}