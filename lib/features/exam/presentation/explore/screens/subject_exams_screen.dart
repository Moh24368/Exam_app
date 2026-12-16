import 'dart:async';

import 'package:exam/config/base_state/base_state.dart';
import 'package:exam/core/theme/ui_strings.dart';
import 'package:exam/features/exam/domain/entities/exam_entity.dart';
import 'package:exam/config/di/di.dart';
import 'package:exam/config/routes/page_routes_name.dart';
import 'package:exam/core/theme/app_text_style.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';
import 'package:exam/features/exam/presentation/explore/cubit/subjectExam/subject_exams_event.dart';
import 'package:exam/features/exam/presentation/explore/cubit/subjectExam/subject_exams_intent.dart';
import 'package:exam/features/exam/presentation/explore/cubit/subject_exams_view_model.dart';
import 'package:exam/features/exam/presentation/explore/widgets/error_view.dart';
import 'package:exam/features/exam/presentation/explore/widgets/exam_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SubjectExamsScreen extends StatelessWidget {
  final SubjectEntity subject;

  const SubjectExamsScreen({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<SubjectExamsViewModel>()..doIntent(LoadExamsIntent(subject.id)),
      child: _SubjectExamsView(subject: subject),
    );
  }
}

class _SubjectExamsView extends StatefulWidget {
  final SubjectEntity subject;

  const _SubjectExamsView({required this.subject});

  @override
  State<_SubjectExamsView> createState() => _SubjectExamsViewState();
}

class _SubjectExamsViewState extends State<_SubjectExamsView> {
  late final SubjectExamsViewModel _viewModel;
  StreamSubscription<SubjectExamsEvent>? _eventSubscription;

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<SubjectExamsViewModel>();
    _eventSubscription = _viewModel.events.listen(_handleEvent);
  }

  void _handleEvent(SubjectExamsEvent event) {
    switch (event) {
      case NavigateToStartExamEvent(:final exam):
        context.pushNamed(
          PageRoutesName.startExam,
          extra: (exam: exam, subject: widget.subject),
        );
    }
  }

  @override
  void dispose() {
    _eventSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.subject.name)),
      body: BlocBuilder<SubjectExamsViewModel, BaseState<List<ExamEntity>>>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.errMsg != null) {
            return ErrorView(
              message: state.errMsg!,
              onRetry: () =>
                  _viewModel.doIntent(LoadExamsIntent(widget.subject.id)),
            );
          }
          final exams = state.data ?? [];
          if (exams.isEmpty) {
            return Center(
              child: Text(
                UiStrings.noExamsAvailable,
                style: AppTextStyle.subtitleStyle.copyWith(fontSize: 14.sp),
              ),
            );
          }
          return ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            itemCount: exams.length,
            separatorBuilder: (_, __) => SizedBox(height: 12.h),
            itemBuilder: (_, index) {
              final exam = exams[index];
              return ExamCard(
                exam: exam,
                iconUrl: widget.subject.icon,
                onTap: () => _viewModel.doIntent(ExamClickedIntent(exam)),
              );
            },
          );
        },
      ),
    );
  }
}
