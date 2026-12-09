import 'package:exam/features/exam/data/models/response/correct_question_model.dart';
import 'package:exam/features/exam/data/models/response/wrong_question_model.dart';
import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';
import 'package:exam/features/exam/domain/entities/question_result_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'check_questions_response_model.g.dart';

@JsonSerializable(createToJson: false)
class CheckQuestionsResponseModel {
  @JsonKey(name: 'WrongQuestions', defaultValue: <WrongQuestionModel>[])
  final List<WrongQuestionModel> wrongQuestions;

  @JsonKey(name: 'correctQuestions', defaultValue: <CorrectQuestionModel>[])
  final List<CorrectQuestionModel> correctQuestions;

  const CheckQuestionsResponseModel({
    required this.wrongQuestions,
    required this.correctQuestions,
  });

  factory CheckQuestionsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CheckQuestionsResponseModelFromJson(json);

  ExamResultEntity toEntity({required List<QuestionEntity> questions}) {
    final serverResults = <String, QuestionResultEntity>{
      for (final r in [
        ...correctQuestions.map((q) => q.toEntity()),
        ...wrongQuestions.map((q) => q.toEntity()),
      ])
        r.questionId: r,
    };

    final results = questions.map((question) {
      return serverResults[question.id] ??
          QuestionResultEntity(
            questionId: question.id,
            selectedAnswerIds: const {},
            correctAnswerIds: question.correctAnswerIds.toSet(),
            isCorrect: false,
          );
    }).toList();

    return ExamResultEntity(results: results);
  }
}