import 'package:auth_crud_user/data/repositories/login_repository_impl.dart';
import 'package:auth_crud_user/data/sources/fake_login_api.dart';
import 'package:auth_crud_user/domain/repositories/login_repository.dart';
import 'package:auth_crud_user/domain/usecases/login/login_user_use_case.dart';
import 'package:auth_crud_user/presentation/login/bloc/login_bloc.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

initDependencies() async {
  // Data sources
  sl.registerLazySingleton(() => FakeLoginApi());

  // Repository
  sl.registerLazySingleton<LoginRepository>(() => LoginRepositoryImpl(sl()));

  // UseCase
  sl.registerLazySingleton(() => LoginUserUseCase(sl()));

  // Bloc
  sl.registerFactory(() => LoginBloc(sl()));
}
