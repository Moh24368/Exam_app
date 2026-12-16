import 'package:equatable/equatable.dart';

class QuestionResultEntity extends Equatable {
  final String questionId;
  final Set<String> selectedAnswerIds; // empty = unanswered
  final Set<String> correctAnswerIds;
  final bool isCorrect;

  const QuestionResultEntity({
    required this.questionId,
    required this.selectedAnswerIds,
    required this.correctAnswerIds,
    required this.isCorrect,
  });

  @override
  List<Object?> get props =>
      [questionId, selectedAnswerIds, correctAnswerIds, isCorrect];
}