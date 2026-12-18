import 'package:exam/features/exam/domain/entities/exam_entity.dart';

sealed class SubjectExamsIntent {
  const SubjectExamsIntent();
}

class LoadExamsIntent extends SubjectExamsIntent {
  final String subjectId;
  const LoadExamsIntent(this.subjectId);
}

class ExamClickedIntent extends SubjectExamsIntent {
  final ExamEntity exam;
  const ExamClickedIntent(this.exam);
}