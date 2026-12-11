import 'package:json_annotation/json_annotation.dart';

import 'question_model.dart';

part 'questions_response.g.dart';

@JsonSerializable(explicitToJson: true)
class QuestionsResponse {
  final String? message;
  final List<QuestionModel>? questions;

  const QuestionsResponse({this.message, this.questions});

  factory QuestionsResponse.fromJson(Map<String, dynamic> json) =>
      _$QuestionsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$QuestionsResponseToJson(this);
}