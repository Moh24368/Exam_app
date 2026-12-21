import 'package:exam/config/routes/page_routes_name.dart';
import 'package:exam/core/theme/ui_strings.dart';
import 'package:exam/features/exam/presentation/args/answers_args.dart';
import 'package:exam/features/exam/presentation/args/score_args.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';


class ScoreScreen extends StatelessWidget {
  final ScoreArgs args;

  const ScoreScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final result = args.result;
    debugPrint('Percentage from API: ${result.percentage}');
    debugPrint('Correct: ${result.correctCount}');
    debugPrint('Incorrect: ${result.incorrectCount}');

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.goNamed(PageRoutesName.home);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(UiStrings.examScore, style: TextStyle(fontSize: 20.sp)),
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new, size: 20.w),
            onPressed: () => context.goNamed(PageRoutesName.home),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 16.h),
              Text(UiStrings.yourScore, style: TextStyle(fontSize: 18.sp)),
              SizedBox(height: 16.h),
              Row(
                children: [
                  ScoreCircle(
                    percentage:
                        double.tryParse(result.percentage.replaceAll('%', ''))
                            ?.round() ??
                        0,
                  ),
                  SizedBox(width: 24.w),
                  Expanded(
                    child: Column(
                      children: [
                        ScoreCount(
                          label: UiStrings.correct,
                          count: result.correctCount,
                          color: colors.primary,
                        ),
                        SizedBox(height: 8.h),
                        ScoreCount(
                          label: UiStrings.incorrect,
                          count: result.incorrectCount,
                          color: colors.error,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 80.h),
              ElevatedButton(
                onPressed: () => context.pushNamed(
                  PageRoutesName.answers,
                  extra: AnswersArgs(
                    questions: args.questions,
                    result: args.result,
                  ),
                ),
                child: const Text(UiStrings.showResults),
              ),
              SizedBox(height: 16.h),
              OutlinedButton(
                onPressed: () => _startAgain(context),
                child: const Text(UiStrings.startAgain),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _startAgain(BuildContext context) {
    context.pushReplacementNamed(
      PageRoutesName.exam,
      pathParameters: {'examId': args.examId},
      queryParameters: {'duration': args.duration.inMinutes.toString()},
    );
  }
}

class ScoreCircle extends StatelessWidget {
  final int percentage;

  const ScoreCircle({super.key, required this.percentage});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: 132.w,
      height: 132.w,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: percentage / 100,
            strokeWidth: 6.w,
            color: colors.primary,
            backgroundColor: colors.error,
          ),
          Center(
            child: Text('$percentage%', style: TextStyle(fontSize: 20.sp)),
          ),
        ],
      ),
    );
  }
}

class ScoreCount extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const ScoreCount({
    super.key,
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 16.sp, color: color),
        ),
        const Spacer(),
        Container(
          width: 25.w,
          height: 25.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 1.5.w),
          ),
          child: Text(
            '$count',
            style: TextStyle(fontSize: 13.sp, color: color),
          ),
        ),
      ],
    );
  }
}
