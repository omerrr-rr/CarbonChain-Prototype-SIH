import 'package:flutter/material.dart';

class KnowledgeHubScreen extends StatelessWidget {
  const KnowledgeHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Knowledge Hub',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView(
              children: [
                _KnowledgeCard(
                  title: 'Blue Carbon Basics',
                  description:
                      'Learn about blue carbon ecosystems and their importance',
                  icon: Icons.waves,
                  color: Colors.blue,
                  onTap: () => _showComingSoon(context, 'Blue Carbon Basics'),
                ),
                _KnowledgeCard(
                  title: 'MRV Framework',
                  description:
                      'Understanding Monitoring, Reporting & Verification',
                  icon: Icons.verified,
                  color: Colors.green,
                  onTap: () => _showComingSoon(context, 'MRV Framework'),
                ),
                _KnowledgeCard(
                  title: 'Carbon Credits',
                  description: 'How carbon credits work and their market value',
                  icon: Icons.eco,
                  color: Colors.teal,
                  onTap: () => _showComingSoon(context, 'Carbon Credits Guide'),
                ),
                _KnowledgeCard(
                  title: 'Investment Guide',
                  description:
                      'Best practices for investing in blue carbon projects',
                  icon: Icons.account_balance,
                  color: Colors.orange,
                  onTap: () => _showComingSoon(context, 'Investment Guide'),
                ),
                _KnowledgeCard(
                  title: 'FAQs',
                  description:
                      'Frequently asked questions about blue carbon MRV',
                  icon: Icons.help,
                  color: Colors.purple,
                  onTap: () => _showComingSoon(context, 'FAQs'),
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

class _KnowledgeCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _KnowledgeCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(description,
                        style:
                            TextStyle(fontSize: 14, color: Colors.grey[600])),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
