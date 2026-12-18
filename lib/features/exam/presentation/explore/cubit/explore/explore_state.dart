import 'package:equatable/equatable.dart';
import 'package:exam/config/base_state/base_state.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';

class ExploreState extends Equatable {
  final BaseState<List<SubjectEntity>> subjectsState;
  final String query;

  const ExploreState({
    this.subjectsState = const BaseState(isLoading: true),
    this.query = '',
  });

  List<SubjectEntity> get filteredSubjects {
    final subjects = subjectsState.data ?? [];
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return subjects;
    return subjects.where((s) => s.name.toLowerCase().contains(q)).toList();
  }
  bool get isSearching => query.trim().isNotEmpty;

  ExploreState copyWith({
    BaseState<List<SubjectEntity>>? subjectsState,
    String? query,
  }) {
    return ExploreState(
      subjectsState: subjectsState ?? this.subjectsState,
      query: query ?? this.query,
    );
  }

  @override
  List<Object?> get props => [subjectsState, query];
}