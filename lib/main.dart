import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/candidate_repository.dart';
import 'data/repositories/vote_repository.dart';
import 'data/services/api_service.dart';
import 'presentation/views/home_view.dart';
import 'providers/auth_provider.dart';
import 'providers/candidate_provider.dart';
import 'providers/vote_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final apiService = ApiService();
  final authRepository = AuthRepository(apiService);
  final candidateRepository = CandidateRepository(apiService);
  final voteRepository = VoteRepository(apiService);

  final authProvider = AuthProvider(authRepository);
  await authProvider.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider(
          create: (_) => CandidateProvider(candidateRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => VoteProvider(voteRepository),
        ),
      ],
      child: const VotingSystemApp(),
    ),
  );
}

class VotingSystemApp extends StatelessWidget {
  const VotingSystemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Voting System App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const HomeView(),
    );
  }
}
