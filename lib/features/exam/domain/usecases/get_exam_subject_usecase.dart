import 'package:exam/features/exam/domain/entities/exam_entity.dart';
import 'package:exam/features/exam/domain/repositories/exam_repo.dart';

class GetExamSubjectUsecase {
  final ExamRepo examRepo;

  GetExamSubjectUsecase(this.examRepo);

  Future<List<ExamEntity>> call() {
    return examRepo.getExamsBySubject('subjectId');
  }
}