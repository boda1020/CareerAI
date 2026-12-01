import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/roadmap.dart';
import '../../../profile/presentation/providers/user_profile_provider.dart';

final roadmapProvider = Provider<Roadmap?>((ref) {
  final profile = ref.watch(userProfileProvider);
  final notifier = ref.read(userProfileProvider.notifier);

  if (profile.selectedTrack.isEmpty) return null;

  final allSkills = notifier.allTrackSkills[profile.selectedTrack] ?? [];
  final steps = allSkills.map((skill) {
    final isCompleted = profile.selectedSkills.contains(skill);
    return RoadmapStep(
      id: skill.toLowerCase().replaceAll(' ', '_'),
      title: skill,
      description: 'Master $skill fundamentals and advanced patterns for ${profile.selectedTrack} development.',
      status: isCompleted ? RoadmapStatus.completed : RoadmapStatus.inProgress,
      resources: ['Official Documentation', 'Best Practices Guide', 'Hands-on Project'],
      estimatedTime: const Duration(hours: 12),
    );
  }).toList();

  return Roadmap(
    id: 'roadmap_${profile.selectedTrack}',
    track: profile.selectedTrack,
    steps: steps,
  );
});
