
import 'package:exam/features/exam/data/models/response/correct_question_model.dart';
import 'package:exam/features/exam/data/models/response/wrong_question_model.dart';
import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'check_questions_response_model.g.dart';

@JsonSerializable(createToJson: false)
class CheckQuestionsResponseModel {
  @JsonKey(name: 'WrongQuestions', defaultValue: <WrongQuestionModel>[])
  final List<WrongQuestionModel> wrongQuestions;

  @JsonKey(name: 'correctQuestions', defaultValue: <CorrectQuestionModel>[])
  final List<CorrectQuestionModel> correctQuestions;

  @JsonKey(defaultValue: 0)
  final int correct;

  @JsonKey(defaultValue: 0)
  final int wrong;

  @JsonKey(defaultValue: '0%')
  final String total;

  const CheckQuestionsResponseModel({
    required this.wrongQuestions,
    required this.correctQuestions,
    required this.correct,
    required this.wrong,
    required this.total,
  });

  factory CheckQuestionsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CheckQuestionsResponseModelFromJson(json);

  ExamResultEntity toEntity() {
    final results = [
      ...correctQuestions.map((question) => question.toEntity()),
      ...wrongQuestions.map((question) => question.toEntity()),
    ];

    return ExamResultEntity(
      results: results,
      correctCount: correct,
      incorrectCount: wrong,
      percentage: total,
    );
  }
}
