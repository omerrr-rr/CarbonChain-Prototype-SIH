import 'package:flutter/material.dart';
import 'investor_projects_screen.dart';
import 'investor_registry_screen.dart';
import 'investor_reports_screen.dart';
import 'knowledge_hub_screen.dart';

class InvestorHomeScreen extends StatelessWidget {
  final int currentIndex;

  const InvestorHomeScreen({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    switch (currentIndex) {
      case 0:
        return const InvestorProjectsScreen();
      case 1:
        return const InvestorRegistryScreen();
      case 2:
        return const InvestorReportsScreen();
      case 3:
        return const KnowledgeHubScreen();
      default:
        return const InvestorProjectsScreen();
    }
  }
}
