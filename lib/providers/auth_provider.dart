import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/user_model.dart';
import '../data/repositories/auth_repository.dart';
import 'base_provider.dart';

class AuthProvider extends BaseProvider {
  final AuthRepository _authRepository;
  UserModel? _user;
  String? _token;

  AuthProvider(this._authRepository);

  UserModel? get user => _user;
  String? get token => _token;
  bool get isAuthenticated => _token != null;
  bool get isAdmin => _user?.role == 'admin';

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token');
    if (_token != null) {
      try {
        await fetchProfile();
      } catch (e) {
        _token = null;
        await prefs.remove('token');
      }
    }
    notifyListeners();
  }

  Future<bool> login(String cnic, String password) async {
    setLoading(true);
    clearError();
    try {
      // Trim inputs to avoid accidental whitespace errors
      final trimmedCnic = cnic.trim();
      final trimmedPassword = password.trim();

      final data = await _authRepository.login(
        cnic: trimmedCnic,
        password: trimmedPassword,
      );

      if (data is! Map) {
        throw 'Invalid response from server';
      }

      _token = data['token'];
      // Based on Swagger response, user fields are at the root
      _user = UserModel.fromJson(data);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', _token!);

      setLoading(false);
      return true;
    } catch (e) {
      setError(e.toString());
      setLoading(false);
      return false;
    }
  }

  Future<bool> signup({
    required String name,
    required int age,
    required String email,
    required String mobile,
    required String address,
    required double salary,
    required String username,
    required String password,
    required String cnic,
    String? role,
    File? profileImage,
  }) async {
    setLoading(true);
    clearError();
    try {
      final data = await _authRepository.signup(
        name: name.trim(),
        age: age,
        email: email.trim(),
        mobile: mobile.trim(),
        address: address.trim(),
        salary: salary,
        username: username.trim(),
        password: password.trim(),
        cnic: cnic.trim(),
        role: role,
        profileImage: profileImage,
      );

      if (data is! Map) {
        throw 'Invalid response from server';
      }

      _token = data['token'];
      // Signup usually returns user in a sub-field or root, checking both
      _user = UserModel.fromJson(data['user'] ?? data);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', _token!);

      setLoading(false);
      return true;
    } catch (e) {
      setError(e.toString());
      setLoading(false);
      return false;
    }
  }

  Future<void> fetchProfile() async {
    try {
      _user = await _authRepository.getProfile();
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logout() async {
    _token = null;
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    notifyListeners();
  }
}
