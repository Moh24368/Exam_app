import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/exam/domain/entities/exam_entity.dart';
import 'package:exam/features/exam/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetExamSubjectUsecase {
  final ExamRepo examRepo;

  GetExamSubjectUsecase(this.examRepo);

  Future<BaseResponse<List<ExamEntity>>> call(String subjectId) {
    return examRepo.getExamsBySubject(subjectId);
  }
}