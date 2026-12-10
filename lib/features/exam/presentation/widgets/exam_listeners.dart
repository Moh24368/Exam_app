import 'package:exam/config/routes/page_routes_name.dart';
import 'package:exam/features/exam/presentation/cubit/exam_state.dart';
import 'package:exam/features/exam/presentation/cubit/exam_view_model.dart';
import 'package:exam/features/exam/presentation/screens/score_screen.dart';
import 'package:exam/features/exam/presentation/widgets/time_out_dialog.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ExamListeners extends StatelessWidget {
  final String examId;
  final Duration duration;
  final Widget child;

  const ExamListeners({
    super.key,
    required this.child,
    required this.examId,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ExamViewModel, ExamState>(
          listenWhen: (prev, curr) => !prev.timeUp && curr.timeUp,
          listener: (context, state) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => BlocProvider.value(
                value: context.read<ExamViewModel>(),
                child: const TimeOutDialog(),
              ),
            );
          },
        ),
        BlocListener<ExamViewModel, ExamState>(
          listenWhen: (prev, curr) => prev.errMsg != curr.errMsg,
          listener: (context, state) {
            if (state.errMsg != null && state.status != ExamStatus.failure) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.errMsg!)));
            }
          },
        ),
        BlocListener<ExamViewModel, ExamState>(
          listenWhen: (prev, curr) =>
              prev.status != curr.status && curr.status == ExamStatus.finished,
          listener: (context, state) {
            if (state.timeUp) {
              Navigator.of(context, rootNavigator: true).pop();
            }
            context.pushReplacementNamed(
              PageRoutesName.score,
              extra: ScoreArgs(
                result: state.result!,
                examId: examId,
                duration: duration,
              ),
            );
          },
        ),
      ],
      child: child,
    );
  }
}
