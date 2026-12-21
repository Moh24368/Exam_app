import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/core/theme/app_text_style.dart';
import 'package:exam/core/theme/ui_strings.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorView({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 48.r, color: AppColors.error),
            SizedBox(height: 12.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyle.bodyStyle.copyWith(fontSize: 14.sp),
            ),
            SizedBox(height: 16.h),
            OutlinedButton(onPressed: onRetry, child: const Text(UiStrings.tryAgain)),
          ],
        ),
      ),
    );
  }
}
