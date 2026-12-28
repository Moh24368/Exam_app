import 'package:equatable/equatable.dart';
import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';


class AttemptEntity extends Equatable {
  final String id;
  final String examId;
  final String examTitle;
  final String subjectName;
  final String? subjectIconUrl;
  final Duration examDuration;
  final Duration timeTaken;
  final DateTime finishedAt;
  final List<QuestionEntity> questions;
  final ExamResultEntity result;

  const AttemptEntity({
    required this.id,
    required this.examId,
    required this.examTitle,
    required this.subjectName,
    required this.subjectIconUrl,
    required this.examDuration,
    required this.timeTaken,
    required this.finishedAt,
    required this.questions,
    required this.result,
  });

  int get totalQuestions => questions.length;
  int get correctCount => result.correctCount;

  @override
  List<Object?> get props => [
        id,
        examId,
        examTitle,
        subjectName,
        subjectIconUrl,
        examDuration,
        timeTaken,
        finishedAt,
        questions,
        result,
      ];
}