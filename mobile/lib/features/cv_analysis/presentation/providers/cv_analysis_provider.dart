import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:career_ai/core/network/api_client.dart';
import '../../data/repositories/cv_analysis_repository_impl.dart';
import '../../domain/entities/cv_analysis.dart';
import '../../domain/repositories/cv_analysis_repository.dart';
import '../../../profile/presentation/providers/user_profile_provider.dart';

final cvAnalysisRepositoryProvider = Provider<CVAnalysisRepository>((ref) {
  final dio = ref.watch(apiClientProvider);
  return CVAnalysisRepositoryImpl(dio);
});

class CVAnalysisState {
  final bool isLoading;
  final CVAnalysis? analysis;
  final String? error;

  CVAnalysisState({this.isLoading = false, this.analysis, this.error});

  CVAnalysisState copyWith({bool? isLoading, CVAnalysis? analysis, String? error}) {
    return CVAnalysisState(
      isLoading: isLoading ?? this.isLoading,
      analysis: analysis ?? this.analysis,
      error: error ?? this.error,
    );
  }
}

class CVAnalysisNotifier extends StateNotifier<CVAnalysisState> {
  final CVAnalysisRepository _repository;
  final Ref _ref;

  CVAnalysisNotifier(this._repository, this._ref) : super(CVAnalysisState());

  Future<void> analyzeResume(File file) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final track = _ref.read(userProfileProvider).selectedTrack;
      final result = await _repository.analyzeCV(file, track.isEmpty ? 'mobile' : track);
      state = state.copyWith(isLoading: false, analysis: result);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final cvAnalysisProvider = StateNotifierProvider<CVAnalysisNotifier, CVAnalysisState>((ref) {
  final repository = ref.watch(cvAnalysisRepositoryProvider);
  return CVAnalysisNotifier(repository, ref);
});
