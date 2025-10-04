import 'package:flutter/material.dart';
import '../models/survey.dart';
import '../services/mock_data_service.dart';

class ProjectProvider extends ChangeNotifier {
  final List<Survey> _projects = MockDataService.getProjects();

  List<Survey> get projects => _projects;

  List<Survey> get approvedProjects =>
      _projects.where((p) => p.status == SurveyStatus.verified).toList();
}
