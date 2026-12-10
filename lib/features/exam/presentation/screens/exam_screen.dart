import 'package:exam/config/di/di.dart';
import 'package:exam/config/routes/page_routes_name.dart';
import 'package:exam/core/theme/ui_strings.dart';
import 'package:exam/features/exam/presentation/cubit/exam_event.dart';
import 'package:exam/features/exam/presentation/cubit/exam_state.dart';
import 'package:exam/features/exam/presentation/cubit/exam_view_model.dart';
import 'package:exam/features/exam/presentation/widgets/exam_body.dart';
import 'package:exam/features/exam/presentation/widgets/exam_listeners.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ExamScreen extends StatelessWidget {
  final String examId;
  final Duration duration;

  const ExamScreen({super.key, required this.examId, required this.duration});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExamViewModel>(
      create: (_) => getIt<ExamViewModel>()
        ..doEvent(LoadExamEvent(examId: examId, duration: duration)),
      child: ExamView(duration: duration, examId: examId),
    );
  }
}

class ExamView extends StatelessWidget {
  final String examId;
  final Duration duration;

  const ExamView({super.key, required this.duration, required this.examId});

  @override
  Widget build(BuildContext context) {
    return ExamListeners(
      examId: examId,
      duration: duration,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) confirmExitExam(context);
        },
        child: Scaffold(
          appBar: ExamAppBar(duration: duration),
          body: const ExamBody(),
        ),
      ),
    );
  }
}

class ExamAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Duration duration;

  const ExamAppBar({super.key, required this.duration});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(UiStrings.exam, style: TextStyle(fontSize: 20.sp)),
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios_new, size: 20.w),
        onPressed: () => confirmExitExam(context),
      ),
      actions: [ExamTimer(totalDuration: duration)],
    );
  }
}

class ExamTimer extends StatelessWidget {
  final Duration totalDuration;

  const ExamTimer({super.key, required this.totalDuration});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<ExamViewModel, ExamState, Duration>(
      selector: (state) => state.remaining,
      builder: (context, remaining) {
        final color =
            remaining <= totalDuration * 0.5 ? Colors.red : Colors.green;

        return Padding(
          padding: EdgeInsets.only(right: 16.w),
          child: Row(
            children: [
              Icon(Icons.alarm, size: 18.w, color: color),
              SizedBox(width: 4.w),
              Text(
                _format(remaining),
                style: TextStyle(fontSize: 14.sp, color: color),
              ),
            ],
          ),
        );
      },
    );
  }

  String _format(Duration d) {
    final minutes = d.inMinutes.toString().padLeft(2, '0');
    final seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes.$seconds';
  }
}

Future<void> confirmExitExam(BuildContext context) async {
  final leave = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text(UiStrings.leaveExamTitle),
      content: const Text(UiStrings.leaveExamMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text(UiStrings.stay),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: const Text(UiStrings.leave),
        ),
      ],
    ),
  );

  if (leave != true || !context.mounted) return;

  if (context.canPop()) {
    context.pop();
  } else {
    context.goNamed(PageRoutesName.home);
  }
}