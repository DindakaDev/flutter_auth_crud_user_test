import 'package:auth_crud_user/data/repositories/login_repository_impl.dart';
import 'package:auth_crud_user/data/repositories/user_repository_impl.dart';
import 'package:auth_crud_user/data/sources/fake_login_api.dart';
import 'package:auth_crud_user/data/sources/fake_user_api.dart';
import 'package:auth_crud_user/domain/repositories/login_repository.dart';
import 'package:auth_crud_user/domain/repositories/user_repository.dart';
import 'package:auth_crud_user/domain/usecases/login/login_user_use_case.dart';
import 'package:auth_crud_user/domain/usecases/users/create_user_use_case.dart';
import 'package:auth_crud_user/domain/usecases/users/delete_user_use_case.dart';
import 'package:auth_crud_user/domain/usecases/users/get_user_use_case.dart';
import 'package:auth_crud_user/domain/usecases/users/get_users_use_case.dart';
import 'package:auth_crud_user/domain/usecases/users/update_user_use_case.dart';
import 'package:auth_crud_user/presentation/login/login_viewmodel.dart';
import 'package:auth_crud_user/presentation/users/add_edit/user_add_edit_viewmodel.dart';
import 'package:auth_crud_user/presentation/users/list/user_list_viewmodel.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

initDependencies() async {
  // Data sources
  sl.registerLazySingleton(() => FakeLoginApi());
  sl.registerLazySingleton(() => FakeUserApi());

  // Repository
  sl.registerLazySingleton<LoginRepository>(() => LoginRepositoryImpl(sl()));
  sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(sl()));

  // UseCase
  //---   START: LOGIN USE CASE   ---
  sl.registerLazySingleton(() => LoginUserUseCase(sl()));
  //---   END:   LOGIN USE CASE   ---

  //---   START: USERS USE CASE   ---
  sl.registerLazySingleton(() => GetUsersUseCase(sl()));
  sl.registerLazySingleton(() => GetUserUseCase(sl()));
  sl.registerLazySingleton(() => CreateUserUseCase(sl()));
  sl.registerLazySingleton(() => UpdateUserUseCase(sl()));
  sl.registerLazySingleton(() => DeleteUserUseCase(sl()));
  //---   END:   USERS USE CASE   ---

  // ViewModel
  sl.registerFactory(() => LoginViewModel());
  sl.registerFactory(() => UserListViewModel());
  sl.registerFactory(() => UserAddEditViewModel());
}
