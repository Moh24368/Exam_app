import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';

class AnswersArgs {
  final List<QuestionEntity> questions;
  final ExamResultEntity result;

  const AnswersArgs({required this.questions, required this.result});
}