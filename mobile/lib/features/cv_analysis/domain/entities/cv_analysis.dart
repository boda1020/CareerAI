class CVExtraction {
  final String? name;
  final String? email;
  final String? phone;
  final List<String> skills;
  final double? experienceYears;
  final List<String> education;
  final String? summary;

  CVExtraction({
    this.name,
    this.email,
    this.phone,
    this.skills = const [],
    this.experienceYears,
    this.education = const [],
    this.summary,
  });
}

class CVAnalysis {
  final CVExtraction extraction;
  final List<String> missingSkills;
  final int readinessScore;
  final List<String> recommendations;

  CVAnalysis({
    required this.extraction,
    this.missingSkills = const [],
    this.readinessScore = 0,
    this.recommendations = const [],
  });
}
