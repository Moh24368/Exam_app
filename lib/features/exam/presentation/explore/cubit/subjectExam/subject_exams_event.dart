import 'package:exam/features/exam/domain/entities/exam_entity.dart';

sealed class SubjectExamsEvent {
  const SubjectExamsEvent();
}

class NavigateToStartExamEvent extends SubjectExamsEvent {
  final ExamEntity exam;
  const NavigateToStartExamEvent(this.exam);
}