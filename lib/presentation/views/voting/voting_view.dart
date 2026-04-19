import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/candidate_provider.dart';
import '../../../providers/vote_provider.dart';
import '../../../providers/auth_provider.dart';

class VotingView extends StatefulWidget {
  const VotingView({super.key});

  @override
  State<VotingView> createState() => _VotingViewState();
}

class _VotingViewState extends State<VotingView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        context.read<CandidateProvider>().fetchCandidates());
  }

  @override
  Widget build(BuildContext context) {
    final candidateProvider = context.watch<CandidateProvider>();
    final voteProvider = context.watch<VoteProvider>();
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Election Candidates'),
        actions: [
          IconButton(
            onPressed: () => candidateProvider.fetchCandidates(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: candidateProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : candidateProvider.error != null
              ? Center(child: Text(candidateProvider.error!))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: candidateProvider.candidates.length,
                  itemBuilder: (context, index) {
                    final candidate = candidateProvider.candidates[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: ListTile(
                        title: Text(candidate.name),
                        subtitle: Text('Party: ${candidate.party}'),
                        trailing: ElevatedButton(
                          onPressed: authProvider.user?.isVoted == true
                              ? null
                              : () async {
                                  final success = await voteProvider.castVote(candidate.id);
                                  if (success && mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Vote cast successfully!')),
                                    );
                                    await authProvider.fetchProfile(); // Update voting status
                                  }
                                },
                          child: Text(authProvider.user?.isVoted == true ? 'Voted' : 'Vote'),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
