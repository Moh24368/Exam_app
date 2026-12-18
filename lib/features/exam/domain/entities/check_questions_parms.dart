import 'package:exam/features/exam/domain/entities/question_entity.dart';

class CheckQuestionsParams {
  final List<QuestionEntity> questions;
  final Map<String, Set<String>> selectedAnswers; 
  final Duration timeTaken;

  const CheckQuestionsParams({
    required this.questions,
    required this.selectedAnswers,
    required this.timeTaken,
  });
}