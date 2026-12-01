import 'dart:io';
import 'package:dio/dio.dart';
import '../../domain/entities/cv_analysis.dart';
import '../../domain/repositories/cv_analysis_repository.dart';

class CVAnalysisRepositoryImpl implements CVAnalysisRepository {
  final Dio _dio;

  CVAnalysisRepositoryImpl(this._dio);

  @override
  Future<CVAnalysis> analyzeCV(File file, String targetTrack) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(file.path, filename: 'resume.pdf'),
    });

    final response = await _dio.post(
      '/cv-analysis/analyze',
      data: formData,
      queryParameters: {'track': targetTrack},
      options: Options(contentType: 'multipart/form-data'),
    );

    final data = response.data;
    final extractionData = data['extraction'];

    return CVAnalysis(
      extraction: CVExtraction(
        name: extractionData['name'],
        email: extractionData['email'],
        phone: extractionData['phone'],
        skills: List<String>.from(extractionData['skills'] ?? []),
        experienceYears: (extractionData['experience_years'] as num?)?.toDouble(),
        education: List<String>.from(extractionData['education'] ?? []),
        summary: extractionData['summary'],
      ),
      missingSkills: List<String>.from(data['missing_skills'] ?? []),
      readinessScore: data['readiness_score'] ?? 0,
      recommendations: List<String>.from(data['recommendations'] ?? []),
    );
  }
}
