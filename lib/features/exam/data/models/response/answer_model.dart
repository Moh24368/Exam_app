import 'package:exam/features/exam/domain/entities/answer_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'answer_model.g.dart';

@JsonSerializable(createToJson: false)
class AnswerModel {
  final String answer;
  final String key;

  const AnswerModel({required this.answer, required this.key});

  factory AnswerModel.fromJson(Map<String, dynamic> json) =>
      _$AnswerModelFromJson(json);

  AnswerEntity toEntity() => AnswerEntity(id: key, text: answer);
}