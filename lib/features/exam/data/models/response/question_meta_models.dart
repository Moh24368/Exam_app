import 'package:json_annotation/json_annotation.dart';

part 'question_meta_models.g.dart';

@JsonSerializable(createToJson: false)
class ExamSummaryModel {
  final String? title;

  const ExamSummaryModel({this.title});

  factory ExamSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$ExamSummaryModelFromJson(json);
}

@JsonSerializable(createToJson: false)
class SubjectSummaryModel {
  final String? name;
  final String? icon;

  const SubjectSummaryModel({this.name, this.icon});

  factory SubjectSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$SubjectSummaryModelFromJson(json);
}