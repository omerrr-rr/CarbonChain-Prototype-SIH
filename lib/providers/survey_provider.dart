import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/survey.dart';
import '../services/mock_data_service.dart';

class SurveyProvider extends ChangeNotifier {
  final List<Survey> _surveys = MockDataService.getSurveys();
  bool _isLoading = false;

  List<Survey> get surveys => _surveys;
  bool get isLoading => _isLoading;

  List<Survey> get pendingSurveys =>
      _surveys.where((s) => s.status == SurveyStatus.pending).toList();

  Future<void> addSurvey({
    required String species,
    required double area,
    required String soilSampleId,
    required double latitude,
    required double longitude,
    required List<String> imageUrls,
  }) async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    final survey = Survey(
      id: const Uuid().v4(),
      species: species,
      area: area,
      soilSampleId: soilSampleId,
      latitude: latitude,
      longitude: longitude,
      imageUrls: imageUrls,
      createdAt: DateTime.now(),
    );

    _surveys.insert(0, survey);
    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateSurveyStatus(String surveyId, SurveyStatus status) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    final index = _surveys.indexWhere((s) => s.id == surveyId);
    if (index != -1) {
      final carbonCredits = status == SurveyStatus.verified
          ? (_surveys[index].area * 0.5) // 0.5 credits per sq.m
          : 0.0;

      _surveys[index] = _surveys[index].copyWith(
        status: status,
        carbonCredits: carbonCredits,
      );
    }

    _isLoading = false;
    notifyListeners();
  }

  int get totalSurveysSubmitted => _surveys.length;

  double get totalCarbonCreditsEarned => _surveys
      .where((s) =>
          s.status == SurveyStatus.verified ||
          s.status == SurveyStatus.credited)
      .fold(0.0, (sum, survey) => sum + survey.carbonCredits);
}
