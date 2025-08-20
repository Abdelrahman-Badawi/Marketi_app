import 'package:get_it/get_it.dart';
import 'package:marketi_app/core/networking/dio_helper.dart';
import 'package:marketi_app/core/utils/storage_helper.dart';
import 'package:marketi_app/features/auth/login/presentation/cubit/login_cubit.dart';
import 'package:marketi_app/features/auth/login/data/repo/login_repo.dart';
import 'package:marketi_app/features/auth/register/presentation/cubit/register_cubit.dart';
import 'package:marketi_app/features/auth/register/data/repo/register_repo.dart';
import 'package:marketi_app/features/forgot_password/presentation/cubit/reset_password_cubit.dart';
import 'package:marketi_app/features/forgot_password/data/repo/rest_password_repo.dart';

GetIt sl = GetIt.instance;

void setupServiceLocator() {
  DioHelper dio = DioHelper();

  sl.registerSingleton<DioHelper>(dio);

  sl.registerLazySingleton(() => StorageHelper());

  sl.registerLazySingleton(() => LoginRepo(sl<DioHelper>()));
  sl.registerLazySingleton(() => RegisterRepo(sl<DioHelper>()));
   sl.registerLazySingleton(() => ForgotPasswordRepo(sl<DioHelper>()));

  sl.registerFactory(() => LoginCubit(sl<LoginRepo>()));
  sl.registerFactory(() => RegisterCubit(sl<RegisterRepo>()));
  sl.registerFactory(() => ForgotPasswordCubit(sl<ForgotPasswordRepo>())); 

}
