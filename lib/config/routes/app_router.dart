import 'package:exam/config/di/di.dart';
import 'package:exam/config/routes/app_route_paths.dart';
import 'package:exam/config/routes/page_routes_name.dart';
import 'package:exam/config/routes/route_error_screen.dart';
import 'package:exam/features/auth/presentation/forget_password/cubit/forgot_password_cubit.dart';
import 'package:exam/features/auth/presentation/forget_password/screens/forget_password_screen.dart';
import 'package:exam/features/auth/presentation/forget_password/screens/reset_password_screen.dart';
import 'package:exam/features/auth/presentation/forget_password/screens/verification_code_screen.dart';
import 'package:exam/features/auth/presentation/signin/screens/signin_screen.dart';
import 'package:exam/features/auth/presentation/signup/screens/signup_screen.dart';
import 'package:exam/features/exam/presentation/args/answers_args.dart';
import 'package:exam/features/exam/presentation/args/score_args.dart';
import 'package:exam/features/exam/presentation/screens/answers_screen.dart';
import 'package:exam/features/exam/domain/entities/exam_entity.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';
import 'package:exam/features/exam/presentation/explore/screens/explore_screen.dart';
import 'package:exam/features/exam/presentation/explore/screens/start_exam_screen.dart';
import 'package:exam/features/exam/presentation/explore/screens/subject_exams_screen.dart';
import 'package:exam/features/exam/presentation/screens/exam_screen.dart';
import 'package:exam/features/exam/presentation/screens/score_screen.dart';
import 'package:exam/features/home/presentation/screens/home_screen.dart';
import 'package:exam/features/profile/presentation/cubit/change_password/change_password_view_model.dart';
import 'package:exam/features/profile/presentation/cubit/profile/profile_view_model.dart';
import 'package:exam/features/profile/presentation/cubit/profile/profile_intent.dart';
import 'package:exam/features/profile/presentation/screens/change_password_screen.dart';
import 'package:exam/features/profile/presentation/screens/profile_screen.dart';
import 'package:exam/features/results/presentation/screens/results_screen.dart';
import 'package:exam/features/splash_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: PageRoutePaths.splash,
  routes: [
    GoRoute(
      name: PageRoutesName.splash,
      path: PageRoutePaths.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      name: PageRoutesName.login,
      path: PageRoutePaths.login,
      builder: (context, state) => const SigninScreen(),
    ),
    GoRoute(
      name: PageRoutesName.signup,
      path: PageRoutePaths.signup,
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      name: PageRoutesName.forgetpassword,
      path: PageRoutePaths.forgetpassword,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<ForgotPasswordCubit>(),
        child: const ForgetPasswordScreen(),
      ),
    ),
    GoRoute(
      name: PageRoutesName.verificationcode,
      path: PageRoutePaths.verificationcode,
      builder: (context, state) => BlocProvider.value(
        value: state.extra as ForgotPasswordCubit,
        child: const VerificationCodeScreen(),
      ),
    ),
    GoRoute(
      name: PageRoutesName.resetpassword,
      path: PageRoutePaths.resetpassword,
      builder: (context, state) => BlocProvider.value(
        value: state.extra as ForgotPasswordCubit,
        child: const ResetPasswordScreen(),
      ),
    ),
    GoRoute(
      name: PageRoutesName.home,
      path: PageRoutePaths.home,
      redirect: (context, state) => PageRoutePaths.explore,
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          HomeScreen(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: PageRoutesName.explore,
              path: PageRoutePaths.explore,
              builder: (context, state) => const ExploreScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: PageRoutesName.result,
              path: PageRoutePaths.result,
              builder: (context, state) => const ResultsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: PageRoutesName.profile,
              path: PageRoutePaths.profile,
              builder: (context, state) => BlocProvider(
                create: (_) =>
                    getIt<ProfileViewModel>()..doIntent(const LoadProfileIntent()),
                child: const ProfileScreen(),
              ),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      name: PageRoutesName.changePassword,
      path: PageRoutePaths.changePassword,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<ChangePasswordViewModel>(),
        child: const ChangePasswordScreen(),
      ),
    ),
    GoRoute(
      name: PageRoutesName.subjectExams,
      path: PageRoutePaths.subjectExams,
      builder: (context, state) =>
          SubjectExamsScreen(subject: state.extra as SubjectEntity),
    ),
    GoRoute(
      name: PageRoutesName.startExam,
      path: PageRoutePaths.startExam,
      builder: (context, state) {
        final args = state.extra as StartExamArgs;
        return StartExamScreen(exam: args.exam, subject: args.subject);
      },
    ),
    GoRoute(
      name: PageRoutesName.exam,
      path: PageRoutePaths.exam,
      builder: (context, state) {
        final extra = state.extra;

        if (extra is ExamEntity) {
          return ExamScreen(
            examId: extra.id,
            duration: Duration(minutes: extra.duration),
          );
        }

        final examId = state.uri.queryParameters['examId']!;
        final duration = int.parse(state.uri.queryParameters['duration']!);

        return ExamScreen(
          examId: examId,
          duration: Duration(minutes: duration),
        );
      },
    ),
    GoRoute(
      name: PageRoutesName.score,
      path: PageRoutePaths.score,
      builder: (context, state) {
        final args = state.extra;

        if (args is! ScoreArgs) {
          return const RouteErrorScreen(
            message: 'Invalid score screen arguments.',
          );
        }

        return ScoreScreen(args: args);
      },
    ),

    GoRoute(
      name: PageRoutesName.answers,
      path: PageRoutePaths.answers,
      builder: (context, state) {
        final args = state.extra;
        if (args is! AnswersArgs) {
          return const RouteErrorScreen(
            message: 'Invalid answers screen arguments.',
          );
        }
        return AnswersScreen(args: args);
      },
    ),
  ],
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
);
