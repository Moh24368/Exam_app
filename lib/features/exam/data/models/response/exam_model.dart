import 'package:json_annotation/json_annotation.dart';
import '../../../domain/entities/exam_entity.dart';

part 'exam_model.g.dart';

@JsonSerializable()
class ExamModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? title;
  final int? duration;
  final String? subject;
  final int? numberOfQuestions;
  final bool? active;

  const ExamModel({
    this.id,
    this.title,
    this.duration,
    this.subject,
    this.numberOfQuestions,
    this.active,
  });

  factory ExamModel.fromJson(Map<String, dynamic> json) =>
      _$ExamModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExamModelToJson(this);

  ExamEntity toEntity() {
    return ExamEntity(
      id: id ?? '',
      title: title ?? '',
      duration: duration ?? 0,
      numberOfQuestions: numberOfQuestions ?? 0, 
      subjectId: subject ?? '',
    );
  }
}