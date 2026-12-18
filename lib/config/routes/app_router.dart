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
import 'package:exam/features/exam/presentation/screens/exam_screen.dart';
import 'package:exam/features/exam/presentation/screens/score_screen.dart';
import 'package:exam/features/home/presentation/screens/home_screen.dart';
import 'package:exam/features/splash_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final GoRouter appRouter = GoRouter(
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
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      name: PageRoutesName.exam,
      path: PageRoutePaths.exam,
      builder: (context, state) => const ExamScreen(
        examId: '69d980117c82914570305dd5',
        duration: Duration(minutes: 1),
      ),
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
