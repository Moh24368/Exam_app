import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/core/theme/ui_strings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';


class UpdateButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isLoading;

  const UpdateButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      child: isLoading
          ? SizedBox.square(
              dimension: 20.r,
              child: const CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.white,
                backgroundColor: Colors.transparent,
              ),
            )
          : const Text(UiStrings.update),
    );
  }
}
