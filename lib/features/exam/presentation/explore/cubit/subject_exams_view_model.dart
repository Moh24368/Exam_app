import 'dart:async';

import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/config/base_state/base_state.dart';
import 'package:exam/features/exam/domain/entities/exam_entity.dart';
import 'package:exam/features/exam/domain/usecases/get_exam_subject_usecase.dart';
import 'package:exam/features/exam/presentation/explore/cubit/subjectExam/subject_exams_event.dart';
import 'package:exam/features/exam/presentation/explore/cubit/subjectExam/subject_exams_intent.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class SubjectExamsViewModel extends Cubit<BaseState<List<ExamEntity>>> {
  final GetExamSubjectUsecase _getExamSubject;
  final _eventController = StreamController<SubjectExamsEvent>.broadcast();

  SubjectExamsViewModel(this._getExamSubject)
      : super(const BaseState(isLoading: true));

  Stream<SubjectExamsEvent> get events => _eventController.stream;

  void doIntent(SubjectExamsIntent intent) {
    switch (intent) {
      case LoadExamsIntent(:final subjectId):
        _loadExams(subjectId);
      case ExamClickedIntent(:final exam):
        _eventController.add(NavigateToStartExamEvent(exam));
    }
  }

  Future<void> _loadExams(String subjectId) async {
    emit(const BaseState(isLoading: true));
    final result = await _getExamSubject(subjectId);
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse(:final data):
        emit(BaseState(data: data));
      case ErrorBaseResponse(:final errMessage):
        emit(BaseState(errMsg: errMessage));
    }
  }

  @override
  Future<void> close() {
    _eventController.close();
    return super.close();
  }
}