import 'package:equatable/equatable.dart';
import 'package:exam/features/exam/domain/entities/exam_info_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';

class ExamContentEntity extends Equatable {
  final ExamInfoEntity info;
  final List<QuestionEntity> questions;

  const ExamContentEntity({required this.info, required this.questions});

  @override
  List<Object?> get props => [info, questions];
}