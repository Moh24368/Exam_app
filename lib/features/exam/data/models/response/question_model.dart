import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/question_entity.dart';
import 'answer_model.dart';

part 'question_model.g.dart';

@JsonSerializable(explicitToJson: true)
class QuestionModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? question;
  final List<AnswerModel>? answers;
  final String? type;
  final String? correct;

  const QuestionModel({
    this.id,
    this.question,
    this.answers,
    this.type,
    this.correct,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$QuestionModelToJson(this);

  QuestionEntity toEntity() {
    return QuestionEntity(
      id: id ?? '',
      question: question ?? '',
      answers: answers?.map((a) => a.answer ?? '').toList() ?? [],
      type: type ?? '',
      correctKey: correct ?? '',
    );
  }
}