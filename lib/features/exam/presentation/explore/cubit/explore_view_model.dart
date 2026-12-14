import 'dart:async';

import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/config/base_state/base_state.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';
import 'package:exam/features/exam/domain/usecases/get_all_subjects_usecase.dart';
import 'package:exam/features/exam/presentation/explore/cubit/explore/explore_event.dart';
import 'package:exam/features/exam/presentation/explore/cubit/explore/explore_intent.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExploreViewModel extends Cubit<BaseState<List<SubjectEntity>>> {
  final GetAllSubjectsUsecase _getAllSubjects;
  final _eventController = StreamController<ExploreEvent>.broadcast();

  List<SubjectEntity> _allSubjects = [];
  String _query = '';

  ExploreViewModel(this._getAllSubjects)
      : super(const BaseState(isLoading: true));

  Stream<ExploreEvent> get events => _eventController.stream;

  void doIntent(ExploreIntent intent) {
    switch (intent) {
      case LoadSubjectsIntent():
        _loadSubjects();
      case SearchChangedIntent(:final query):
        _search(query);
      case SubjectClickedIntent(:final subject):
        _eventController.add(NavigateToSubjectExamsEvent(subject));
    }
  }

  Future<void> _loadSubjects() async {
    emit(const BaseState(isLoading: true));
    final result = await _getAllSubjects();
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse(:final data):
        _allSubjects = data;
        emit(BaseState(data: _filteredSubjects()));
      case ErrorBaseResponse(:final errMessage):
        emit(BaseState(errMsg: errMessage));
    }
  }

  void _search(String query) {
    _query = query;
    if (state.isLoading || state.errMsg != null) return;
    emit(BaseState(data: _filteredSubjects()));
  }

  List<SubjectEntity> _filteredSubjects() {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _allSubjects;
    return _allSubjects
        .where((s) => s.name.toLowerCase().contains(q))
        .toList();
  }

  @override
  Future<void> close() {
    _eventController.close();
    return super.close();
  }
}