import 'package:exam/config/di/di.dart';
import 'package:exam/core/theme/ui_strings.dart';
import 'package:exam/features/results/presentation/cubit/results_event.dart';
import 'package:exam/features/results/presentation/cubit/results_view_model.dart';
import 'package:exam/features/results/presentation/widgets/results_body.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ResultsViewModel>(
      create: (_) =>
          getIt<ResultsViewModel>()..doEvent(const LoadResultsEvent()),
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Padding(
            padding: EdgeInsets.only(left: 16.w),
            child: Text(UiStrings.results, style: TextStyle(fontSize: 20.sp)),
          ),
        ),
        body: const ResultsBody(),
      ),
    );
  }
}