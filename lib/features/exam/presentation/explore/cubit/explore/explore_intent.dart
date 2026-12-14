import 'package:exam/features/exam/domain/entities/subject_entity.dart';

sealed class ExploreIntent {
  const ExploreIntent();
}

class LoadSubjectsIntent extends ExploreIntent {
  const LoadSubjectsIntent();
}

class SearchChangedIntent extends ExploreIntent {
  final String query;
  const SearchChangedIntent(this.query);
}

class SubjectClickedIntent extends ExploreIntent {
  final SubjectEntity subject;
  const SubjectClickedIntent(this.subject);
}