import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';
import 'package:exam/features/exam/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllSubjectsUsecase {
  final ExamRepo examRepo;

  GetAllSubjectsUsecase(this.examRepo);

  Future<BaseResponse<List<SubjectEntity>>> call() {
    return examRepo.getAllSubjects();
  }
}