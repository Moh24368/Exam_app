import 'package:exam/features/exam/data/models/response/question_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'questions_response_model.g.dart';

@JsonSerializable(createToJson: false)
class QuestionsResponseModel {
  final List<QuestionModel> questions;

  const QuestionsResponseModel({required this.questions});

  factory QuestionsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionsResponseModelFromJson(json);
}