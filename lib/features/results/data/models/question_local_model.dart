class QuestionLocalModel {
  final String id;
  final String text;
  final int type;
  final List<AnswerLocalModel> answers;
  final List<String> correctAnswerIds;

  const QuestionLocalModel({
    required this.id,
    required this.text,
    required this.type,
    required this.answers,
    required this.correctAnswerIds,
  });
}

class AnswerLocalModel {
  final String id;
  final String text;

  const AnswerLocalModel({required this.id, required this.text});
}
