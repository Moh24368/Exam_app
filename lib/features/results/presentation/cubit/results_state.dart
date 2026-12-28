import 'package:equatable/equatable.dart';
import 'package:exam/config/base_state/base_state.dart';
import 'package:exam/features/results/domain/entities/attempt_entity.dart';

class ResultsState extends Equatable {
  final BaseState<List<AttemptEntity>> attemptsState;

  const ResultsState({
    this.attemptsState = const BaseState<List<AttemptEntity>>(isLoading: true),
  });

  Map<String, List<AttemptEntity>> get attemptsBySubject {
    final grouped = <String, List<AttemptEntity>>{};
    for (final attempt in attemptsState.data ?? const <AttemptEntity>[]) {
      grouped.putIfAbsent(attempt.subjectName, () => []).add(attempt);
    }
    return grouped;
  }

  ResultsState copyWith({BaseState<List<AttemptEntity>>? attemptsState}) {
    return ResultsState(attemptsState: attemptsState ?? this.attemptsState);
  }

  @override
  List<Object?> get props => [attemptsState];
}