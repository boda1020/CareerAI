import 'package:flutter/material.dart';

enum RoadmapStatus { locked, inProgress, completed }

class RoadmapStep {
  final String id;
  final String title;
  final String description;
  final RoadmapStatus status;
  final List<String> resources;
  final Duration estimatedTime;

  RoadmapStep({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    this.resources = const [],
    this.estimatedTime = Duration.zero,
  });
}

class Roadmap {
  final String id;
  final String track;
  final List<RoadmapStep> steps;

  Roadmap({
    required this.id,
    required this.track,
    required this.steps,
  });

  double get progress {
    if (steps.isEmpty) return 0.0;
    final completed = steps.where((s) => s.status == RoadmapStatus.completed).length;
    return completed / steps.length;
  }
}
