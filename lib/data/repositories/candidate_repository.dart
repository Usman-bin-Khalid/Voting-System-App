import 'package:dio/dio.dart';
import '../../core/utils/api_constants.dart';
import '../models/candidate_model.dart';
import '../services/api_service.dart';

class CandidateRepository {
  final ApiService _apiService;

  CandidateRepository(this._apiService);

  Future<List<CandidateModel>> getCandidates() async {
    try {
      final response = await _apiService.dio.get(ApiConstants.candidates);
      final List<dynamic> data = response.data;
      return data.map((json) => CandidateModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw e.response?.data['message'] ?? 'Failed to fetch candidates';
    }
  }

  Future<CandidateModel> createCandidate({
    required String name,
    required String party,
    required int age,
  }) async {
    try {
      final response = await _apiService.dio.post(
        ApiConstants.candidates,
        data: {
          'name': name,
          'party': party,
          'age': age,
        },
      );
      return CandidateModel.fromJson(response.data);
    } on DioException catch (e) {
      throw e.response?.data['message'] ?? 'Failed to create candidate';
    }
  }
}
