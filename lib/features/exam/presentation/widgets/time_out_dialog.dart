import 'package:exam/core/constants/app_images.dart';
import 'package:exam/core/theme/ui_strings.dart';
import 'package:exam/features/exam/presentation/cubit/exam_event.dart';
import 'package:exam/features/exam/presentation/cubit/exam_state.dart';
import 'package:exam/features/exam/presentation/cubit/exam_view_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class TimeOutDialog extends StatelessWidget {
  const TimeOutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return PopScope(
      canPop: false,
      child: Dialog(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImages.sandclock,
                    width: 45.w,
                    height: 86.w,
                  ),
                  SizedBox(width: 18.w),
                  Text(
                    UiStrings.timeOut,
                    style: TextStyle(fontSize: 24.sp, color: colors.error),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              BlocSelector<ExamViewModel, ExamState, bool>(
                selector: (state) => state.status == ExamStatus.submitting,
                builder: (context, isSubmitting) {
                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isSubmitting
                          ? null
                          : () => context
                              .read<ExamViewModel>()
                              .doEvent(const SubmitEvent()),
                      child: isSubmitting
                          ? SizedBox(
                              width: 18.w,
                              height: 18.w,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Text(UiStrings.viewScore),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}