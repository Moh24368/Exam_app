import 'package:json_annotation/json_annotation.dart';

import 'package:exam/features/exam/domain/entities/subject_entity.dart';

part 'subject_model.g.dart';

@JsonSerializable()
class SubjectModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? name;
  final String? icon;

  const SubjectModel({this.id, this.name, this.icon});

  factory SubjectModel.fromJson(Map<String, dynamic> json) =>
      _$SubjectModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectModelToJson(this);

    SubjectEntity toEntity() {
    return SubjectEntity(
      id: id ?? '',
      name: name ?? '',
      icon: icon ?? '',
    );
  }
}