import 'package:dio/dio.dart';
import '../../core/utils/api_constants.dart';
import '../models/vote_result_model.dart';
import '../services/api_service.dart';

class VoteRepository {
  final ApiService _apiService;

  VoteRepository(this._apiService);

  Future<Map<String, dynamic>> castVote(String candidateId) async {
    try {
      final response = await _apiService.dio.post('${ApiConstants.vote}/$candidateId');
      return response.data;
    } on DioException catch (e) {
      throw e.response?.data['message'] ?? 'Failed to cast vote';
    }
  }

  Future<List<VoteResultModel>> getResults() async {
    try {
      final response = await _apiService.dio.get(ApiConstants.results);
      final List<dynamic> data = response.data;
      return data.map((json) => VoteResultModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw e.response?.data['message'] ?? 'Failed to fetch results';
    }
  }

  Future<Map<String, dynamic>> getAdminVoters(String candidateId) async {
    try {
      final response = await _apiService.dio.get('${ApiConstants.adminVoters}/$candidateId');
      return response.data;
    } on DioException catch (e) {
      throw e.response?.data['message'] ?? 'Failed to fetch voters list';
    }
  }
}
