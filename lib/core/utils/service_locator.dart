import 'package:get_it/get_it.dart';
import 'package:marketi_app/core/networking/dio_helper.dart';
import 'package:marketi_app/core/utils/storage_helper.dart';
import 'package:marketi_app/features/Home/data/repo/brand_repo.dart';
import 'package:marketi_app/features/Home/data/repo/category_product_repo.dart';
import 'package:marketi_app/features/Home/data/repo/products_repo.dart';
import 'package:marketi_app/features/Home/data/repo/specific_category_repo.dart';
import 'package:marketi_app/features/Home/presentation/cubit/brands_cubit/brands_cubit.dart';
import 'package:marketi_app/features/Home/presentation/cubit/category_cubit/category_cubit.dart';
import 'package:marketi_app/features/Home/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:marketi_app/features/Home/presentation/cubit/spacefic_category/specific_category_cubit.dart';
import 'package:marketi_app/features/auth/login/presentation/cubit/login_cubit.dart';
import 'package:marketi_app/features/auth/login/data/repo/login_repo.dart';
import 'package:marketi_app/features/auth/register/presentation/cubit/register_cubit.dart';
import 'package:marketi_app/features/auth/register/data/repo/register_repo.dart';
import 'package:marketi_app/features/cart/data/repo/cart_repo.dart';
import 'package:marketi_app/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:marketi_app/features/forgot_password/presentation/cubit/reset_password_cubit.dart';
import 'package:marketi_app/features/forgot_password/data/repo/rest_password_repo.dart';
import 'package:marketi_app/features/search/data/repo/search_repo.dart';
import 'package:marketi_app/features/search/presentation/cubit/search_cubit.dart';

GetIt sl = GetIt.instance;

void setupServiceLocator() {
  DioHelper dio = DioHelper();

  sl.registerSingleton<DioHelper>(dio);

  sl.registerLazySingleton(() => StorageHelper());

  sl.registerLazySingleton(() => LoginRepo(sl<DioHelper>()));
  sl.registerLazySingleton(() => RegisterRepo(sl<DioHelper>()));
  sl.registerLazySingleton(() => ForgotPasswordRepo(sl<DioHelper>()));
  // Products repo
  sl.registerLazySingleton(() => ProductsRepo(sl<DioHelper>()));

  // Categories repo
sl.registerLazySingleton(() => CategoryProductsRepo(sl<DioHelper>()));
sl.registerLazySingleton(() => SpecificCategoryRepo(sl<DioHelper>()));

// Brands repo
sl.registerLazySingleton(() => BrandsRepo(sl<DioHelper>()));
sl.registerLazySingleton(() => SearchRepo(sl<DioHelper>()));
 sl.registerLazySingleton(() => CartRepo(sl<DioHelper>()));
// sl.registerLazySingleton(() => CartRepo(sl<DioHelper>()));

  sl.registerFactory(() => LoginCubit(sl<LoginRepo>()));
  sl.registerFactory(() => RegisterCubit(sl<RegisterRepo>()));
  sl.registerFactory(() => ForgotPasswordCubit(sl<ForgotPasswordRepo>()));
  sl.registerFactory(() => ProductsCubit(sl<ProductsRepo>()));
sl.registerFactory(() => CategoryProductsCubit(sl<CategoryProductsRepo>()));
sl.registerFactory(() => BrandsCubit(sl<BrandsRepo>()));
sl.registerFactory(() => SpecificCategoryCubit(sl<SpecificCategoryRepo>()));
sl.registerFactory(() => SearchCubit(sl<SearchRepo>()));
  sl.registerFactory(() => CartCubit(sl<CartRepo>()));
  //sl.registerFactory(() => CartCubit(sl<CartRepo>()));
}
