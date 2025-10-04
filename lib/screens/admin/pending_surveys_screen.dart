import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/survey_provider.dart';
import '../../models/survey.dart';

class PendingSurveysScreen extends StatelessWidget {
  const PendingSurveysScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pending Surveys',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Consumer<SurveyProvider>(
              builder: (context, provider, child) {
                final pendingSurveys = provider.pendingSurveys;

                if (pendingSurveys.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 64,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'No pending surveys',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                        Text(
                          'All surveys have been reviewed',
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: pendingSurveys.length,
                  itemBuilder: (context, index) {
                    final survey = pendingSurveys[index];
                    return _PendingSurveyCard(survey: survey);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PendingSurveyCard extends StatelessWidget {
  final Survey survey;

  const _PendingSurveyCard({required this.survey});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    survey.status.displayName,
                    style: TextStyle(
                      color: survey.status.color,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.square_foot, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  'Area: ${survey.area} sq.m',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const SizedBox(width: 16),
                Icon(Icons.science, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  'Sample: ${survey.soilSampleId}',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
            if (survey.carbonCredits > 0) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.eco, size: 16, color: Colors.green),
                  const SizedBox(width: 4),
                  Text(
                    'Credits: ${survey.carbonCredits.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 8),
            Text(
              'Created: ${_formatDate(survey.createdAt)}',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
