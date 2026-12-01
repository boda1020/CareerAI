import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserProfile {
  final String selectedTrack;
  final List<String> selectedSkills;
  final String experienceLevel;

  UserProfile({
    this.selectedTrack = '',
    this.selectedSkills = const [],
    this.experienceLevel = 'Junior',
  });

  UserProfile copyWith({
    String? selectedTrack,
    List<String>? selectedSkills,
    String? experienceLevel,
  }) {
    return UserProfile(
      selectedTrack: selectedTrack ?? this.selectedTrack,
      selectedSkills: selectedSkills ?? this.selectedSkills,
      experienceLevel: experienceLevel ?? this.experienceLevel,
    );
  }
}

class UserProfileNotifier extends StateNotifier<UserProfile> {
  UserProfileNotifier() : super(UserProfile());

  // Global Data Strategy
  final Map<String, List<String>> allTrackSkills = {
    'mobile': ['Flutter', 'Dart', 'FastAPI', 'Swift', 'Kotlin', 'Firebase', 'Git', 'REST APIs', 'SQL'],
    'web': ['React', 'TypeScript', 'Node.js', 'Next.js', 'PostgreSQL', 'Docker', 'Tailwind', 'Git'],
    'ai': ['Python', 'PyTorch', 'TensorFlow', 'Pandas', 'SQL', 'HuggingFace', 'NumPy'],
    'devops': ['Docker', 'Kubernetes', 'AWS', 'Terraform', 'CI/CD', 'Linux', 'Nginx', 'Prometheus'],
    'desktop': ['C++', 'Qt', '.NET', 'C#', 'Rust', 'Electron', 'SQLite'],
    'cyber': ['Kali Linux', 'Wireshark', 'Metasploit', 'Python', 'Networking', 'Security'],
  };

  void updateTrack(String track) {
    state = state.copyWith(selectedTrack: track, selectedSkills: []);
  }

  void toggleSkill(String skill) {
    final skills = List<String>.from(state.selectedSkills);
    if (skills.contains(skill)) {
      skills.remove(skill);
    } else {
      skills.add(skill);
    }
    state = state.copyWith(selectedSkills: skills);
  }

  void updateExperience(String level) {
    state = state.copyWith(experienceLevel: level);
  }

  List<String> getMissingSkills() {
    if (state.selectedTrack.isEmpty) return [];
    final allSkills = allTrackSkills[state.selectedTrack] ?? [];
    return allSkills.where((s) => !state.selectedSkills.contains(s)).toList();
  }
}

final userProfileProvider = StateNotifierProvider<UserProfileNotifier, UserProfile>((ref) {
  return UserProfileNotifier();
});
