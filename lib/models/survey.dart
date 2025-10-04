import 'package:flutter/material.dart';

class Survey {
  final String id;
  final String species;
  final double area;
  final String soilSampleId;
  final double latitude;
  final double longitude;
  final List<String> imageUrls;
  final DateTime createdAt;
  final SurveyStatus status;
  final double carbonCredits;

  Survey({
    required this.id,
    required this.species,
    required this.area,
    required this.soilSampleId,
    required this.latitude,
    required this.longitude,
    required this.imageUrls,
    required this.createdAt,
    this.status = SurveyStatus.pending,
    this.carbonCredits = 0.0,
  });

  Survey copyWith({
    String? id,
    String? species,
    double? area,
    String? soilSampleId,
    double? latitude,
    double? longitude,
    List<String>? imageUrls,
    DateTime? createdAt,
    SurveyStatus? status,
    double? carbonCredits,
  }) {
    return Survey(
      id: id ?? this.id,
      species: species ?? this.species,
      area: area ?? this.area,
      soilSampleId: soilSampleId ?? this.soilSampleId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      imageUrls: imageUrls ?? this.imageUrls,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      carbonCredits: carbonCredits ?? this.carbonCredits,
    );
  }
}

enum SurveyStatus { pending, verified, credited, rejected }

extension SurveyStatusExtension on SurveyStatus {
  String get displayName {
    switch (this) {
      case SurveyStatus.pending:
        return 'Pending';
      case SurveyStatus.verified:
        return 'Verified';
      case SurveyStatus.credited:
        return 'Credited';
      case SurveyStatus.rejected:
        return 'Rejected';
    }
  }

  Color get color {
    switch (this) {
      case SurveyStatus.pending:
        return Colors.orange;
      case SurveyStatus.verified:
        return Colors.blue;
      case SurveyStatus.credited:
        return Colors.green;
      case SurveyStatus.rejected:
        return Colors.red;
    }
  }
}
