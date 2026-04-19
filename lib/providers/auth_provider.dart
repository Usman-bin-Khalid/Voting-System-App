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
      final data = await _authRepository.login(cnic: cnic, password: password);
      _token = data['token'];
      _user = UserModel.fromJson(data); // The login response seems to include user fields directly
      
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
        name: name,
        age: age,
        email: email,
        mobile: mobile,
        address: address,
        salary: salary,
        username: username,
        password: password,
        cnic: cnic,
        role: role,
        profileImage: profileImage,
      );
      
      _token = data['token'];
      _user = UserModel.fromJson(data['user']);
      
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
