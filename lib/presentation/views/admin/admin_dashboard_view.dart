import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/candidate_provider.dart';
import '../../../providers/vote_provider.dart';

class AdminDashboardView extends StatefulWidget {
  const AdminDashboardView({super.key});

  @override
  State<AdminDashboardView> createState() => _AdminDashboardViewState();
}

class _AdminDashboardViewState extends State<AdminDashboardView> {
  final _nameController = TextEditingController();
  final _partyController = TextEditingController();
  final _ageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<VoteProvider>().fetchResults());
  }

  void _showAddCandidateDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Candidate'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Name')),
            TextField(controller: _partyController, decoration: const InputDecoration(labelText: 'Party')),
            TextField(
              controller: _ageController,
              decoration: const InputDecoration(labelText: 'Age'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final success = await context.read<CandidateProvider>().addCandidate(
                    name: _nameController.text,
                    party: _partyController.text,
                    age: int.parse(_ageController.text),
                  );
              if (success && mounted) {
                Navigator.pop(context);
                context.read<VoteProvider>().fetchResults(); // Refresh results
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final voteProvider = context.watch<VoteProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: RefreshIndicator(
        onRefresh: () => voteProvider.fetchResults(),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Live Results',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...voteProvider.results.map((result) => Card(
                  child: ListTile(
                    title: Text(result.name),
                    subtitle: Text(result.party),
                    trailing: Text(
                      '${result.voteCount} Votes',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ),
                )),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: _showAddCandidateDialog,
              icon: const Icon(Icons.add),
              label: const Text('Add New Candidate'),
              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(56)),
            ),
          ],
        ),
      ),
    );
  }
}
