import '../data/models/candidate_model.dart';
import '../data/repositories/candidate_repository.dart';
import 'base_provider.dart';

class CandidateProvider extends BaseProvider {
  final CandidateRepository _candidateRepository;
  List<CandidateModel> _candidates = [];

  CandidateProvider(this._candidateRepository);

  List<CandidateModel> get candidates => _candidates;

  Future<void> fetchCandidates() async {
    setLoading(true);
    clearError();
    try {
      _candidates = await _candidateRepository.getCandidates();
      setLoading(false);
    } catch (e) {
      setError(e.toString());
      setLoading(false);
    }
  }

  Future<bool> addCandidate({
    required String name,
    required String party,
    required int age,
  }) async {
    setLoading(true);
    clearError();
    try {
      await _candidateRepository.createCandidate(
        name: name,
        party: party,
        age: age,
      );
      await fetchCandidates(); // Refresh list
      setLoading(false);
      return true;
    } catch (e) {
      setError(e.toString());
      setLoading(false);
      return false;
    }
  }
}
