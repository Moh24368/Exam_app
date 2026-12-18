import 'dart:async';

import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/config/base_state/base_state.dart';
import 'package:exam/features/exam/domain/usecases/get_all_subjects_usecase.dart';
import 'package:exam/features/exam/presentation/explore/cubit/explore/explore_event.dart';
import 'package:exam/features/exam/presentation/explore/cubit/explore/explore_intent.dart';
import 'package:exam/features/exam/presentation/explore/cubit/explore/explore_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExploreViewModel extends Cubit<ExploreState> {
  final GetAllSubjectsUsecase _getAllSubjects;
  final _eventController = StreamController<ExploreEvent>.broadcast();

  ExploreViewModel(this._getAllSubjects) : super(const ExploreState());

  Stream<ExploreEvent> get events => _eventController.stream;

  void doIntent(ExploreIntent intent) {
    switch (intent) {
      case LoadSubjectsIntent():
        _loadSubjects();
      case SearchChangedIntent(:final query):
        emit(state.copyWith(query: query));
      case SubjectClickedIntent(:final subject):
        _eventController.add(NavigateToSubjectExamsEvent(subject));
    }
  }

  Future<void> _loadSubjects() async {
    emit(state.copyWith(subjectsState: const BaseState(isLoading: true)));
    final result = await _getAllSubjects();
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse(:final data):
        emit(state.copyWith(subjectsState: BaseState(data: data)));
      case ErrorBaseResponse(:final errMessage):
        emit(state.copyWith(subjectsState: BaseState(errMsg: errMessage)));
    }
  }

  @override
  Future<void> close() {
    _eventController.close();
    return super.close();
  }
}