import 'package:exam/features/exam/domain/entities/subject_entity.dart';

sealed class ExploreEvent {
  const ExploreEvent();
}

class NavigateToSubjectExamsEvent extends ExploreEvent {
  final SubjectEntity subject;
  const NavigateToSubjectExamsEvent(this.subject);
}