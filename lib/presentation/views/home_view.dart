import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/auth_provider.dart';
import 'auth/login_view.dart';
import 'auth/signup_view.dart';
import 'voting/voting_view.dart';
import 'admin/admin_dashboard_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.how_to_vote_rounded,
                size: 64,
                color: AppColors.primary,
              ).animate().fade().scale(curve: Curves.easeOutBack),
              const SizedBox(height: 32),
              Text(
                authProvider.isAuthenticated
                    ? 'Welcome, ${authProvider.user?.name}'
                    : AppStrings.welcomeTitle,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: -1,
                    ),
              ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1),
              const SizedBox(height: 16),
              Text(
                authProvider.isAuthenticated
                    ? 'Role: ${authProvider.user?.role?.toUpperCase()}'
                    : AppStrings.welcomeSubtitle,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondaryLight,
                    ),
              ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.1),
              const SizedBox(height: 48),
              if (!authProvider.isAuthenticated) ...[
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginView()),
                    );
                  },
                  child: const Text(AppStrings.loginLabel),
                ).animate().fadeIn(delay: 600.ms).scale(begin: const Offset(0.8, 0.8)),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SignupView()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(56),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text(AppStrings.signupLabel),
                ).animate().fadeIn(delay: 800.ms).scale(begin: const Offset(0.8, 0.8)),
              ] else ...[
                ElevatedButton(
                  onPressed: () {
                    if (authProvider.isAdmin) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const AdminDashboardView()),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const VotingView()),
                      );
                    }
                  },
                  child: const Text('Go to Dashboard'),
                ).animate().fadeIn(delay: 600.ms).scale(),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () => authProvider.logout(),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(56),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Logout'),
                ).animate().fadeIn(delay: 800.ms).scale(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
