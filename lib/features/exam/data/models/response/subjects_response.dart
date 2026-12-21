import 'package:json_annotation/json_annotation.dart';

import 'metadata_model.dart';
import 'subject_model.dart';

part 'subjects_response.g.dart';

@JsonSerializable()
class SubjectsResponse {
  final String? message;
  final MetadataModel? metadata;
  final List<SubjectModel>? subjects;

  const SubjectsResponse({this.message, this.metadata, this.subjects});

  factory SubjectsResponse.fromJson(Map<String, dynamic> json) =>
      _$SubjectsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectsResponseToJson(this);
}