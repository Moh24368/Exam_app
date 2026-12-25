class QuestionResultLocalModel {
  final String questionId;
  final List<String> selectedAnswerIds;
  final List<String> correctAnswerIds;
  final bool isCorrect;

  const QuestionResultLocalModel({
    required this.questionId,
    required this.selectedAnswerIds,
    required this.correctAnswerIds,
    required this.isCorrect,
  });
}
