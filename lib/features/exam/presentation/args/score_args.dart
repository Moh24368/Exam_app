import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';

class ScoreArgs {
  final ExamResultEntity result;
  final List<QuestionEntity> questions;
  final String examId;
  final Duration duration;

  const ScoreArgs({
    required this.result,
    required this.questions,
    required this.examId,
    required this.duration,
  });
}