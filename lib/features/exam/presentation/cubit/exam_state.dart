import 'package:equatable/equatable.dart';
import 'package:exam/config/base_state/base_state.dart';
import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';

class ExamState extends Equatable {
  final BaseState<List<QuestionEntity>> questionsState;
  final BaseState<ExamResultEntity> submitState;

  final int currentIndex;
  final Map<String, Set<String>> selected;
  final Duration remaining;
  final bool timeUp;

  const ExamState({
    this.questionsState = const BaseState<List<QuestionEntity>>(),
    this.submitState = const BaseState<ExamResultEntity>(),
    this.currentIndex = 0,
    this.selected = const {},
    this.remaining = Duration.zero,
    this.timeUp = false,
  });

  List<QuestionEntity> get questions => questionsState.data ?? const [];

  ExamResultEntity? get result => submitState.data;

  QuestionEntity get currentQuestion => questions[currentIndex];

  bool get isLastQuestion =>
      questions.isNotEmpty && currentIndex == questions.length - 1;

  bool get canInteract =>
      !timeUp &&
      !questionsState.isLoading &&
      !submitState.isLoading &&
      questions.isNotEmpty;

  bool get isFinished => submitState.data != null;

  ExamState copyWith({
    BaseState<List<QuestionEntity>>? questionsState,
    BaseState<ExamResultEntity>? submitState,
    int? currentIndex,
    Map<String, Set<String>>? selected,
    Duration? remaining,
    bool? timeUp,
  }) {
    return ExamState(
      questionsState: questionsState ?? this.questionsState,
      submitState: submitState ?? this.submitState,
      currentIndex: currentIndex ?? this.currentIndex,
      selected: selected ?? this.selected,
      remaining: remaining ?? this.remaining,
      timeUp: timeUp ?? this.timeUp,
    );
  }

  @override
  List<Object?> get props => [
    questionsState,
    submitState,
    currentIndex,
    selected,
    remaining,
    timeUp,
  ];
}
