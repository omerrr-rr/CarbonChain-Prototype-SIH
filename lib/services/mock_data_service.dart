import 'package:uuid/uuid.dart';
import '../models/survey.dart';
import '../models/transaction.dart';

class MockDataService {
  static List<Survey> getSurveys() {
    return [
      Survey(
        id: const Uuid().v4(),
        species: 'Rhizophora mangle',
        area: 150.5,
        soilSampleId: 'RS-001',
        latitude: 25.7617,
        longitude: -80.1918,
        imageUrls: ['image1.jpg', 'image2.jpg'],
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        status: SurveyStatus.verified,
        carbonCredits: 75.25,
      ),
      Survey(
        id: const Uuid().v4(),
        species: 'Avicennia marina',
        area: 200.0,
        soilSampleId: 'RS-002',
        latitude: 25.7500,
        longitude: -80.2000,
        imageUrls: ['image3.jpg'],
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        status: SurveyStatus.pending,
      ),
    ];
  }

  static List<Survey> getProjects() {
    return [
      Survey(
        id: const Uuid().v4(),
        species: 'Sonneratia alba',
        area: 300.0,
        soilSampleId: 'RS-003',
        latitude: 25.8000,
        longitude: -80.1500,
        imageUrls: ['image4.jpg', 'image5.jpg'],
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
        status: SurveyStatus.verified,
        carbonCredits: 150.0,
      ),
      Survey(
        id: const Uuid().v4(),
        species: 'Laguncularia racemosa',
        area: 120.0,
        soilSampleId: 'RS-004',
        latitude: 25.7200,
        longitude: -80.2500,
        imageUrls: ['image6.jpg'],
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        status: SurveyStatus.credited,
        carbonCredits: 60.0,
      ),
    ];
  }

  static List<Transaction> getTransactions() {
    return [
      Transaction(
        id: const Uuid().v4(),
        projectId: 'proj-001',
        credits: 75.25,
        date: DateTime.now().subtract(const Duration(days: 1)),
        type: TransactionType.earned,
        description: 'Carbon credits from Rhizophora mangle project',
      ),
      Transaction(
        id: const Uuid().v4(),
        projectId: 'proj-002',
        credits: 150.0,
        date: DateTime.now().subtract(const Duration(days: 7)),
        type: TransactionType.earned,
        description: 'Carbon credits from Sonneratia alba project',
      ),
    ];
  }
}
