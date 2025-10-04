import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/survey_provider.dart';
import '../../widgets/stats_card.dart';
import 'new_survey_screen.dart';
import 'projects_list_screen.dart';
import 'wallet_screen.dart';

class NGOHomeScreen extends StatelessWidget {
  final int currentIndex;

  const NGOHomeScreen({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    switch (currentIndex) {
      case 0:
        return _DashboardTab();
      case 1:
        return const NewSurveyScreen();
      case 2:
        return const ProjectsListScreen();
      case 3:
        return const WalletScreen();
      default:
        return _DashboardTab();
    }
  }
}

class _DashboardTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<SurveyProvider>(
      builder: (context, surveyProvider, child) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Dashboard Overview',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: StatsCard(
                      title: 'Total Surveys',
                      value: surveyProvider.totalSurveysSubmitted.toString(),
                      icon: Icons.assignment,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: StatsCard(
                      title: 'Carbon Credits',
                      value: surveyProvider.totalCarbonCreditsEarned
                          .toStringAsFixed(1),
                      icon: Icons.eco,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              _QuickActionCard(
                title: 'Submit New Survey',
                subtitle: 'Capture new project data',
                icon: Icons.add_circle,
                onTap: () {
                  // This would be handled by bottom nav
                },
              ),
              _QuickActionCard(
                title: 'View Projects',
                subtitle: 'Check your submitted projects',
                icon: Icons.folder,
                onTap: () {
                  // This would be handled by bottom nav
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
          child: Icon(
            icon,
            color: Theme.of(context).primaryColor,
          ),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
