import 'dart:io';
import 'package:dio/dio.dart';
import '../../core/utils/api_constants.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import 'package:http_parser/http_parser.dart';

class AuthRepository {
  final ApiService _apiService;

  AuthRepository(this._apiService);

  Future<Map<String, dynamic>> signup({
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
    try {
      FormData formData = FormData.fromMap({
        'name': name,
        'age': age,
        'email': email,
        'mobile': mobile,
        'address': address,
        'salary': salary,
        'username': username,
        'password': password,
        'cnic': cnic,
        if (role != null) 'role': role,
      });

      if (profileImage != null) {
        String fileName = profileImage.path.split('/').last;
        formData.files.add(
          MapEntry(
            'profileimage',
            await MultipartFile.fromFile(
              profileImage.path,
              filename: fileName,
              contentType: MediaType(
                'image',
                'jpeg',
              ), // Or dynamic based on extension
            ),
          ),
        );
      }

      final response = await _apiService.dio.post(
        ApiConstants.signup,
        data: formData,
      );

      return response.data;
    } on DioException catch (e) {
      if (e.response?.data is Map) {
        throw e.response?.data['message'] ?? 'Signup failed';
      }
      throw e.message ?? 'Signup failed';
    }
  }

  Future<Map<String, dynamic>> login({
    required String cnic,
    required String password,
  }) async {
    try {
      final response = await _apiService.dio.post(
        ApiConstants.login,
        data: {'cnic': cnic, 'password': password},
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response?.data is Map) {
        throw e.response?.data['message'] ?? 'Login failed';
      }
      throw e.message ?? 'Login failed';
    }
  }

  Future<UserModel> getProfile() async {
    try {
      final response = await _apiService.dio.get(ApiConstants.profile);
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.data is Map) {
        throw e.response?.data['message'] ?? 'Failed to get profile';
      }
      throw e.message ?? 'Failed to get profile';
    }
  }
}
