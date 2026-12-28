import 'package:exam/core/theme/ui_strings.dart';
import 'package:exam/features/results/presentation/cubit/results_event.dart';
import 'package:exam/features/results/presentation/cubit/results_state.dart';
import 'package:exam/features/results/presentation/cubit/results_view_model.dart';
import 'package:exam/features/results/presentation/widgets/results_message.dart';
import 'package:exam/features/results/presentation/widgets/subject_section.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ResultsBody extends StatelessWidget {
  const ResultsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResultsViewModel, ResultsState>(
      builder: (context, state) {
        final attemptsState = state.attemptsState;

        if (attemptsState.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (attemptsState.errMsg != null) {
          return ResultsMessage(
            message: attemptsState.errMsg!,
            actionLabel: UiStrings.retry,
            onAction: () => context.read<ResultsViewModel>().doEvent(
              const LoadResultsEvent(),
            ),
          );
        }

        final groups = state.attemptsBySubject;
        if (groups.isEmpty) {
          return const ResultsMessage(message: UiStrings.noResultsYet);
        }

        return ListView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          children: [
            for (final entry in groups.entries)
              SubjectSection(subject: entry.key, attempts: entry.value),
          ],
        );
      },
    );
  }
}
