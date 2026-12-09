import 'package:exam/core/utils/split_keys.dart';
import 'package:exam/features/exam/domain/entities/question_result_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'correct_question_model.g.dart';

@JsonSerializable(createToJson: false)
class CorrectQuestionModel {
  @JsonKey(name: 'QID')
  final String id;
  final String correctAnswer;

  const CorrectQuestionModel({required this.id, required this.correctAnswer});

  factory CorrectQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$CorrectQuestionModelFromJson(json);

  QuestionResultEntity toEntity() => QuestionResultEntity(
        questionId: id,
        selectedAnswerIds: splitKeys(correctAnswer),
        correctAnswerIds: splitKeys(correctAnswer),
        isCorrect: true,
      );
}