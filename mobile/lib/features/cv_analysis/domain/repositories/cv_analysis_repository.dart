import 'dart:io';
import '../entities/cv_analysis.dart';

abstract class CVAnalysisRepository {
  Future<CVAnalysis> analyzeCV(File file, String targetTrack);
}
