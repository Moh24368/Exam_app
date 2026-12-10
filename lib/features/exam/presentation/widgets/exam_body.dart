import 'package:exam/core/theme/ui_strings.dart';
import 'package:exam/features/exam/presentation/cubit/exam_event.dart';
import 'package:exam/features/exam/presentation/cubit/exam_state.dart';
import 'package:exam/features/exam/presentation/cubit/exam_view_model.dart';
import 'package:exam/features/exam/presentation/widgets/answer_option_tile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ExamBody extends StatelessWidget {
  const ExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExamViewModel, ExamState>(
      buildWhen: (prev, curr) => prev.status != curr.status,
      builder: (context, state) {
        return switch (state.status) {
          ExamStatus.loading =>
            const Center(child: CircularProgressIndicator()),
          ExamStatus.failure => ExamErrorView(
              message: state.errMsg,
              onRetry: () =>
                  context.read<ExamViewModel>().doEvent(const RetryEvent()),
            ),
          _ => const QuestionView(),
        };
      },
    );
  }
}

class ExamErrorView extends StatelessWidget {
  final String? message;
  final VoidCallback onRetry;

  const ExamErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message ?? '', textAlign: TextAlign.center),
            SizedBox(height: 16.h),
            OutlinedButton(
              onPressed: onRetry,
              child: const Text(UiStrings.retry),
            ),
          ],
        ),
      ),
    );
  }
}

class QuestionView extends StatelessWidget {
  const QuestionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const QuestionHeader(),
          SizedBox(height: 16.h),
          const Expanded(child: AnswersList()),
          SizedBox(height: 16.h),
          const ExamNavigationButtons(),
        ],
      ),
    );
  }
}

class QuestionHeader extends StatelessWidget {
  const QuestionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExamViewModel, ExamState>(
      buildWhen: (prev, curr) => prev.currentIndex != curr.currentIndex,
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            QuestionProgressBar(
              current: state.currentIndex + 1,
              total: state.questions.length,
            ),
            SizedBox(height: 24.h),
            Text(
              state.currentQuestion.text,
              style: TextStyle(fontSize: 18.sp),
            ),
          ],
        );
      },
    );
  }
}

class QuestionProgressBar extends StatelessWidget {
  final int current;
  final int total;

  const QuestionProgressBar({
    super.key,
    required this.current,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          UiStrings.questionProgress(current, total),
          style: TextStyle(fontSize: 14.sp),
        ),
        SizedBox(height: 4.h),
        ClipRRect(
          borderRadius: BorderRadius.circular(4.r),
          child: LinearProgressIndicator(
            value: total == 0 ? 0 : current / total,
            minHeight: 6.h,
          ),
        ),
      ],
    );
  }
}

class AnswersList extends StatelessWidget {
  const AnswersList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExamViewModel, ExamState>(
      buildWhen: (prev, curr) =>
          prev.currentIndex != curr.currentIndex ||
          prev.selected != curr.selected ||
          prev.canInteract != curr.canInteract,
      builder: (context, state) {
        final question = state.currentQuestion;
        final selected = state.selected[question.id] ?? const <String>{};

        return ListView.separated(
          itemCount: question.answers.length,
          separatorBuilder: (_,_) => SizedBox(height: 12.h),
          itemBuilder: (context, index) {
            final answer = question.answers[index];
            return AnswerOptionTile(
              text: answer.text,
              type: question.type,
              isSelected: selected.contains(answer.id),
              onTap: state.canInteract
                  ? () => context
                      .read<ExamViewModel>()
                      .doEvent(SelectAnswerEvent(answer.id))
                  : null,
            );
          },
        );
      },
    );
  }
}

class ExamNavigationButtons extends StatelessWidget {
  const ExamNavigationButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ExamViewModel>();

    return BlocBuilder<ExamViewModel, ExamState>(
      buildWhen: (prev, curr) =>
          prev.currentIndex != curr.currentIndex ||
          prev.canInteract != curr.canInteract ||
          prev.status != curr.status,
      builder: (context, state) {
        final isSubmitting = state.status == ExamStatus.submitting;

        return Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: state.canInteract && state.currentIndex > 0
                    ? () => cubit.doEvent(const BackEvent())
                    : null,
                child: const Text(UiStrings.back),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: ElevatedButton(
                onPressed: state.canInteract
                    ? () => cubit.doEvent(const NextEvent())
                    : null,
                child: isSubmitting
                    ? SizedBox(
                        width: 18.w,
                        height: 18.w,
                        child: const CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        state.isLastQuestion
                            ? UiStrings.finish
                            : UiStrings.next,
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}