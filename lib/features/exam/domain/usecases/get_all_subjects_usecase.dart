import 'package:exam/features/exam/domain/entities/subject_entity.dart';
import 'package:exam/features/exam/domain/repositories/exam_repo.dart';

class GetAllSubjectsUsecase {
  final ExamRepo examRepo;

  GetAllSubjectsUsecase(this.examRepo);

  Future<List<SubjectEntity>> call() {
    return examRepo.getallSubjects();
  }
}