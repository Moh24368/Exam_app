import 'package:equatable/equatable.dart';
import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';

enum ExamStatus { loading, inProgress, submitting, finished, failure }

class ExamState extends Equatable {
  final ExamStatus status;
  final List<QuestionEntity> questions;
  final int currentIndex;
  final Map<String, Set<String>> selected; 
  final Duration remaining;
  final bool timeUp;
  final ExamResultEntity? result;
  final String? errMsg;

  const ExamState({
    this.status = ExamStatus.loading,
    this.questions = const [],
    this.currentIndex = 0,
    this.selected = const {},
    this.remaining = Duration.zero,
    this.timeUp = false,
    this.result,
    this.errMsg,
  });

  QuestionEntity get currentQuestion => questions[currentIndex];

  bool get isLastQuestion =>
      questions.isNotEmpty && currentIndex == questions.length - 1;

  bool get canInteract => !timeUp && status == ExamStatus.inProgress;

  ExamState copyWith({
    ExamStatus? status,
    List<QuestionEntity>? questions,
    int? currentIndex,
    Map<String, Set<String>>? selected,
    Duration? remaining,
    bool? timeUp,
    ExamResultEntity? result,
    String? errMsg,
  }) {
    return ExamState(
      status: status ?? this.status,
      questions: questions ?? this.questions,
      currentIndex: currentIndex ?? this.currentIndex,
      selected: selected ?? this.selected,
      remaining: remaining ?? this.remaining,
      timeUp: timeUp ?? this.timeUp,
      result: result ?? this.result,
      errMsg: errMsg,
    );
  }

  @override
  List<Object?> get props => [
        status,
        questions,
        currentIndex,
        selected,
        remaining,
        timeUp,
        result,
        errMsg,
      ];
}