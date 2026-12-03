import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hearai/core/auth/auth_controller.dart';
import 'package:hearai/core/network/api_client.dart';
import 'package:hearai/features/home/data/repositories/dict_repository.dart';
import 'package:hearai/features/home/data/repositories/sentence_repository.dart';
import 'package:hearai/features/setting/data/repositories/trophy_repository.dart';
import 'package:hearai/features/setting/data/repositories/user_repository.dart';
import 'package:hearai/features/sign_up/data/repositories/auth_repository.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  // --- core (infrastructure) ------------------------------------------------
  sl.registerLazySingleton<AuthController>(() => AuthController());

  sl.registerLazySingleton<Dio>(
    () => createApiClient(getToken: () => sl<AuthController>().accessToken),
  );

  // --- data -----------------------------------------------------------------
  sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(sl()));
  sl.registerLazySingleton<TrophyRepository>(() => TrophyRepositoryImpl(sl()));
  sl.registerLazySingleton<SentenceRepository>(
    () => SentenceRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<DictRepository>(() => DictRepositoryImpl(sl()));

  // --- init -----------------------------------------------------------------
  await sl<AuthController>().init();

  // --- features -------------------------------------------------------------
  // sl.registerLazySingleton<SettingController>(
  //   () => SettingController(userRepository: sl()),
  // );
}
