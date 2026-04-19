import '../data/models/vote_result_model.dart';
import '../data/repositories/vote_repository.dart';
import 'base_provider.dart';

class VoteProvider extends BaseProvider {
  final VoteRepository _voteRepository;
  List<VoteResultModel> _results = [];

  VoteProvider(this._voteRepository);

  List<VoteResultModel> get results => _results;

  Future<bool> castVote(String candidateId) async {
    setLoading(true);
    clearError();
    try {
      await _voteRepository.castVote(candidateId);
      setLoading(false);
      return true;
    } catch (e) {
      setError(e.toString());
      setLoading(false);
      return false;
    }
  }

  Future<void> fetchResults() async {
    setLoading(true);
    clearError();
    try {
      _results = await _voteRepository.getResults();
      setLoading(false);
    } catch (e) {
      setError(e.toString());
      setLoading(false);
    }
  }

  Future<Map<String, dynamic>> getVoters(String candidateId) async {
    setLoading(true);
    try {
      final voters = await _voteRepository.getAdminVoters(candidateId);
      setLoading(false);
      return voters;
    } catch (e) {
      setError(e.toString());
      setLoading(false);
      rethrow;
    }
  }
}
