import 'package:exam/core/utils/split_keys.dart';
import 'package:exam/features/exam/domain/entities/question_result_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wrong_question_model.g.dart';

@JsonSerializable(createToJson: false)
class WrongQuestionModel {
  @JsonKey(name: 'QID')
  final String id;
  final String inCorrectAnswer;
  final String correctAnswer;

  const WrongQuestionModel({
    required this.id,
    required this.inCorrectAnswer,
    required this.correctAnswer,
  });

  factory WrongQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$WrongQuestionModelFromJson(json);

  QuestionResultEntity toEntity() => QuestionResultEntity(
    questionId: id,
    selectedAnswerIds: inCorrectAnswer == 'UNANSWERED'
        ? const {}
        : splitKeys(inCorrectAnswer),
    correctAnswerIds: splitKeys(correctAnswer),
    isCorrect: false,
  );
}
