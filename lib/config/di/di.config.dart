// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hive_ce/hive.dart' as _i738;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/auth/data/datasources/auth_api_client.dart' as _i552;
import '../../features/auth/data/datasources/remote/auth_remote_datasources.dart'
    as _i740;
import '../../features/auth/data/datasources/remote/auth_remote_datasources_impl.dart'
    as _i790;
import '../../features/auth/data/datasources/remote/forgot_password_fake_data_source.dart'
    as _i300;
import '../../features/auth/data/datasources/remote/forgot_password_remote_datasource.dart'
    as _i522;
import '../../features/auth/data/datasources/remote/forgot_password_remote_datasource_impl.dart'
    as _i904;
import '../../features/auth/data/repositories/auth_repo_impl.dart' as _i662;
import '../../features/auth/domain/repositories/auth_repo.dart' as _i723;
import '../../features/auth/domain/usecases/forgot_password_use_case.dart'
    as _i18;
import '../../features/auth/domain/usecases/signin_usecase.dart' as _i435;
import '../../features/auth/domain/usecases/signup_usecase.dart' as _i57;
import '../../features/auth/presentation/forget_password/cubit/forgot_password_cubit.dart'
    as _i28;
import '../../features/auth/presentation/signin/cubit/signin_view_model.dart'
    as _i1064;
import '../../features/auth/presentation/signup/cubit/signup_view_model.dart'
    as _i453;
import '../../features/exam/data/datasources/exam_api_client.dart' as _i650;
import '../../features/exam/data/datasources/remote/exam_remote_data_source.dart'
    as _i306;
import '../../features/exam/data/datasources/remote/exam_remote_data_source_impl.dart'
    as _i165;
import '../../features/exam/data/repositories/exam_repo_impl.dart' as _i1047;
import '../../features/exam/domain/repositories/exam_repo.dart' as _i377;
import '../../features/exam/domain/usecases/check_questions_usecase.dart'
    as _i374;
import '../../features/exam/domain/usecases/get_all_subjects_usecase.dart'
    as _i896;
import '../../features/exam/domain/usecases/get_exam_subject_usecase.dart'
    as _i664;
import '../../features/exam/domain/usecases/get_questaions_usecase.dart'
    as _i647;
import '../../features/exam/presentation/cubit/exam_view_model.dart' as _i388;
import '../../features/exam/presentation/explore/cubit/explore_view_model.dart'
    as _i688;
import '../../features/exam/presentation/explore/cubit/subject_exams_view_model.dart'
    as _i627;
import '../../features/profile/data/datasources/profile_api_client.dart'
    as _i436;
import '../../features/profile/data/datasources/remote/profile_data_source_impl.dart'
    as _i985;
import '../../features/profile/data/datasources/remote/profile_remote_data_source.dart'
    as _i414;
import '../../features/profile/data/repositories/profile_repo_impl.dart'
    as _i988;
import '../../features/profile/domain/repositories/profile_repo.dart' as _i791;
import '../../features/profile/domain/usecases/change_password_usecase.dart'
    as _i550;
import '../../features/profile/domain/usecases/edit_profile_usecase.dart'
    as _i994;
import '../../features/profile/domain/usecases/get_profile_usecase.dart'
    as _i965;
import '../../features/profile/domain/usecases/logout_usecase.dart' as _i17;
import '../../features/profile/presentation/cubit/change_password/change_password_view_model.dart'
    as _i843;
import '../../features/profile/presentation/cubit/profile/profile_view_model.dart'
    as _i343;
import '../../features/results/data/datasources/local/history_local_datasource.dart'
    as _i654;
import '../../features/results/data/datasources/local/history_local_datasource_impl.dart'
    as _i792;
import '../../features/results/data/models/exam_attempt_local_model.dart'
    as _i6;
import '../../features/results/data/repositories/history_repo_impl.dart'
    as _i993;
import '../../features/results/domain/repositories/history_repo.dart' as _i311;
import '../../features/results/domain/usecases/get_attempts_usecase.dart'
    as _i751;
import '../../features/results/domain/usecases/save_attempt_usecase.dart'
    as _i570;
import '../../features/results/presentation/cubit/results_view_model.dart'
    as _i411;
import '../network/dio_module.dart' as _i614;
import '../storage/auth_session.dart' as _i687;
import '../storage/secure_storage_service.dart' as _i666;
import '../storage/shared_preferences.dart' as _i31;
import '../storage/storage_module.dart' as _i699;

const String _dev = 'dev';
const String _prod = 'prod';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final storageModule = _$StorageModule();
    final dioModule = _$DioModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => storageModule.sharedPreferences,
      preResolve: true,
    );
    await gh.factoryAsync<_i738.Box<_i6.ExamAttemptLocalModel>>(
      () => storageModule.attemptBox,
      preResolve: true,
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => storageModule.secureStorage,
    );
    gh.factory<_i522.ForgotPasswordRemoteDataSource>(
      () => _i300.ForgotPasswordFakeDataSource(),
      registerFor: {_dev},
    );
    gh.lazySingleton<_i666.SecureStorageService>(
      () => _i666.SecureStorageService(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i31.SharedPreferencesHelper>(
      () => _i31.SharedPreferencesHelper(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i654.HistoryLocalDataSource>(
      () => _i792.HistoryLocalDataSourceImpl(
        gh<_i738.Box<_i6.ExamAttemptLocalModel>>(),
      ),
    );
    gh.lazySingleton<_i687.AuthSession>(
      () => _i687.AuthSession(gh<_i666.SecureStorageService>()),
    );
    gh.factory<_i311.HistoryRepo>(
      () => _i993.HistoryRepoImpl(
        gh<_i654.HistoryLocalDataSource>(),
        gh<_i687.AuthSession>(),
      ),
    );
    gh.singleton<_i361.Dio>(() => dioModule.dio(gh<_i687.AuthSession>()));
    gh.lazySingleton<_i552.AuthApiClient>(
      () => _i552.AuthApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i650.ExamApiClient>(
      () => _i650.ExamApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i436.ProfileApiClient>(
      () => _i436.ProfileApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i306.ExamRemoteDataSource>(
      () => _i165.ExamRemoteDataSourceImpl(gh<_i650.ExamApiClient>()),
    );
    gh.factory<_i740.AuthRemoteDataSource>(
      () => _i790.AuthRemoteDataSourceImpl(gh<_i552.AuthApiClient>()),
    );
    gh.factory<_i522.ForgotPasswordRemoteDataSource>(
      () => _i904.ForgotPasswordRemoteDataSourceImpl(gh<_i552.AuthApiClient>()),
      registerFor: {_prod},
    );
    gh.factory<_i751.GetAttemptsUseCase>(
      () => _i751.GetAttemptsUseCase(gh<_i311.HistoryRepo>()),
    );
    gh.factory<_i570.SaveAttemptUseCase>(
      () => _i570.SaveAttemptUseCase(gh<_i311.HistoryRepo>()),
    );
    gh.factory<_i414.ProfileRemoteDataSource>(
      () => _i985.ProfileRemoteDataSourceImpl(gh<_i436.ProfileApiClient>()),
    );
    gh.factory<_i411.ResultsViewModel>(
      () => _i411.ResultsViewModel(gh<_i751.GetAttemptsUseCase>()),
    );
    gh.factory<_i377.ExamRepo>(
      () => _i1047.ExamRepoImpl(gh<_i306.ExamRemoteDataSource>()),
    );
    gh.factory<_i723.AuthRepo>(
      () => _i662.AuthRepoImpl(
        gh<_i740.AuthRemoteDataSource>(),
        gh<_i687.AuthSession>(),
        gh<_i522.ForgotPasswordRemoteDataSource>(),
      ),
    );
    gh.factory<_i791.ProfileRepo>(
      () => _i988.ProfileRepoImpl(
        gh<_i414.ProfileRemoteDataSource>(),
        gh<_i687.AuthSession>(),
      ),
    );
    gh.factory<_i896.GetAllSubjectsUsecase>(
      () => _i896.GetAllSubjectsUsecase(gh<_i377.ExamRepo>()),
    );
    gh.factory<_i664.GetExamSubjectUsecase>(
      () => _i664.GetExamSubjectUsecase(gh<_i377.ExamRepo>()),
    );
    gh.factory<_i550.ChangePasswordUseCase>(
      () => _i550.ChangePasswordUseCase(gh<_i791.ProfileRepo>()),
    );
    gh.factory<_i994.EditProfileUseCase>(
      () => _i994.EditProfileUseCase(gh<_i791.ProfileRepo>()),
    );
    gh.factory<_i965.GetProfileUseCase>(
      () => _i965.GetProfileUseCase(gh<_i791.ProfileRepo>()),
    );
    gh.factory<_i17.LogoutUseCase>(
      () => _i17.LogoutUseCase(gh<_i791.ProfileRepo>()),
    );
    gh.factory<_i18.ForgotPasswordUseCase>(
      () => _i18.ForgotPasswordUseCase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i18.VerifyResetCodeUseCase>(
      () => _i18.VerifyResetCodeUseCase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i18.ResetPasswordUseCase>(
      () => _i18.ResetPasswordUseCase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i435.SigninUsecase>(
      () => _i435.SigninUsecase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i627.SubjectExamsViewModel>(
      () => _i627.SubjectExamsViewModel(gh<_i664.GetExamSubjectUsecase>()),
    );
    gh.factory<_i28.ForgotPasswordCubit>(
      () => _i28.ForgotPasswordCubit(
        gh<_i18.ForgotPasswordUseCase>(),
        gh<_i18.VerifyResetCodeUseCase>(),
        gh<_i18.ResetPasswordUseCase>(),
      ),
    );
    gh.factory<_i343.ProfileViewModel>(
      () => _i343.ProfileViewModel(
        gh<_i965.GetProfileUseCase>(),
        gh<_i994.EditProfileUseCase>(),
        gh<_i17.LogoutUseCase>(),
      ),
    );
    gh.factory<_i843.ChangePasswordViewModel>(
      () => _i843.ChangePasswordViewModel(gh<_i550.ChangePasswordUseCase>()),
    );
    gh.factory<_i688.ExploreViewModel>(
      () => _i688.ExploreViewModel(gh<_i896.GetAllSubjectsUsecase>()),
    );
    gh.factory<_i57.SignupUseCase>(
      () => _i57.SignupUseCase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i453.SignupViewModel>(
      () => _i453.SignupViewModel(gh<_i57.SignupUseCase>()),
    );
    gh.factory<_i374.CheckQuestionsUseCase>(
      () => _i374.CheckQuestionsUseCase(gh<_i377.ExamRepo>()),
    );
    gh.factory<_i647.GetQuestionsUseCase>(
      () => _i647.GetQuestionsUseCase(gh<_i377.ExamRepo>()),
    );
    gh.factory<_i1064.SigninViewModel>(
      () => _i1064.SigninViewModel(gh<_i435.SigninUsecase>()),
    );
    gh.factory<_i388.ExamViewModel>(
      () => _i388.ExamViewModel(
        gh<_i647.GetQuestionsUseCase>(),
        gh<_i374.CheckQuestionsUseCase>(),
        gh<_i570.SaveAttemptUseCase>(),
      ),
    );
    return this;
  }
}

class _$StorageModule extends _i699.StorageModule {}

class _$DioModule extends _i614.DioModule {}
