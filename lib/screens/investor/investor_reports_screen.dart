import 'package:flutter/material.dart';

class InvestorReportsScreen extends StatelessWidget {
  const InvestorReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Reports & Insights',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _ReportCard(
                  title: 'Portfolio',
                  subtitle: 'Investment overview',
                  icon: Icons.pie_chart,
                  color: Colors.blue,
                  onTap: () => _showComingSoon(context, 'Portfolio Report'),
                ),
                _ReportCard(
                  title: 'Performance',
                  subtitle: 'ROI & metrics',
                  icon: Icons.trending_up,
                  color: Colors.green,
                  onTap: () => _showComingSoon(context, 'Performance Report'),
                ),
                _ReportCard(
                  title: 'Market Analysis',
                  subtitle: 'Market trends',
                  icon: Icons.analytics,
                  color: Colors.orange,
                  onTap: () => _showComingSoon(context, 'Market Analysis'),
                ),
                _ReportCard(
                  title: 'Impact Report',
                  subtitle: 'Environmental impact',
                  icon: Icons.eco,
                  color: Colors.teal,
                  onTap: () => _showComingSoon(context, 'Impact Report'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Coming Soon!'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ReportCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 32,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
