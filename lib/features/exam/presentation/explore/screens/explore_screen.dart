import 'dart:async';

import 'package:exam/config/base_state/base_state.dart';
import 'package:exam/config/di/di.dart';
import 'package:exam/config/routes/page_routes_name.dart';
import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/core/theme/app_text_style.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';
import 'package:exam/features/exam/presentation/explore/cubit/explore/explore_event.dart';
import 'package:exam/features/exam/presentation/explore/cubit/explore/explore_intent.dart';
import 'package:exam/features/exam/presentation/explore/cubit/explore_view_model.dart';
import 'package:exam/features/exam/presentation/explore/widgets/error_view.dart';
import 'package:exam/features/exam/presentation/explore/widgets/subject_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<ExploreViewModel>()..doIntent(const LoadSubjectsIntent()),
      child: const _ExploreView(),
    );
  }
}

class _ExploreView extends StatefulWidget {
  const _ExploreView();

  @override
  State<_ExploreView> createState() => _ExploreViewState();
}

class _ExploreViewState extends State<_ExploreView> {
  late final ExploreViewModel _viewModel;
  StreamSubscription<ExploreEvent>? _eventSubscription;

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<ExploreViewModel>();
    _eventSubscription = _viewModel.events.listen(_handleEvent);
  }

  void _handleEvent(ExploreEvent event) {
    switch (event) {
      case NavigateToSubjectExamsEvent(:final subject):
        context.pushNamed(PageRoutesName.subjectExams, extra: subject);
    }
  }

  @override
  void dispose() {
    _eventSubscription?.cancel();
    super.dispose();
  }

  OutlineInputBorder _searchBorder(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(20.r),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),
              Text(
                'Survey',
                style: AppTextStyle.appBarStyle.copyWith(
                  fontSize: 20.sp,
                  color: AppColors.blue,
                ),
              ),
              SizedBox(height: 16.h),
              TextField(
                onChanged: (query) =>
                    _viewModel.doIntent(SearchChangedIntent(query)),
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: const Icon(Icons.search),
                  isDense: true,
                  filled: true,
                  fillColor: Colors.white,
                  border: _searchBorder(AppColors.black10),
                  enabledBorder: _searchBorder(AppColors.black10),
                  focusedBorder: _searchBorder(AppColors.blue),
                ),
              ),
              SizedBox(height: 24.h),
              Text(
                'Browse by subject',
                style: AppTextStyle.titleStyle.copyWith(fontSize: 16.sp),
              ),
              SizedBox(height: 12.h),
              Expanded(
                child:
                    BlocBuilder<
                      ExploreViewModel,
                      BaseState<List<SubjectEntity>>
                    >(
                      builder: (context, state) {
                        if (state.isLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (state.errMsg != null) {
                          return ErrorView(
                            message: state.errMsg!,
                            onRetry: () =>
                                _viewModel.doIntent(const LoadSubjectsIntent()),
                          );
                        }
                        return _buildSubjects(state.data ?? []);
                      },
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubjects(List<SubjectEntity> subjects) {
    if (subjects.isEmpty) {
      return Center(
        child: Text(
          'No subjects found',
          style: AppTextStyle.subtitleStyle.copyWith(fontSize: 14.sp),
        ),
      );
    }
    return ListView.separated(
      padding: EdgeInsets.only(bottom: 16.h),
      itemCount: subjects.length,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (_, index) {
        final subject = subjects[index];
        return SubjectCard(
          subject: subject,
          onTap: () => _viewModel.doIntent(SubjectClickedIntent(subject)),
        );
      },
    );
  }
}
