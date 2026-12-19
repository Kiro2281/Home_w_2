import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:talker_flutter/talker_flutter.dart';

import 'service_locator.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> setupServiceLocator() async => getIt.init();

@module
abstract class AppModule {
  @singleton
  Talker get talker => TalkerFlutter.init();

  @singleton
  Dio dio(Talker talker) {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://newsapi.org/',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
    dio.interceptors.add(
      TalkerDioLogger(
        talker: talker,
        settings: const TalkerDioLoggerSettings(
          printRequestData: true,
          printRequestHeaders: false,
          printResponseData: true,
          printResponseMessage: true,
          printResponseHeaders: true,
          printResponseTime: true,
          printErrorHeaders: false,
          hiddenHeaders: {'X-Api-Key'},
        ),
      ),
    );
    return dio;
  }
}

// Ручной вариант из первой части урока. Используется вместо getIt.init().
// final module = _ManualModule();
// getIt.registerSingleton<Talker>(module.talker);
// getIt.registerLazySingleton<Dio>(() => module.dio(getIt<Talker>()));
// getIt.registerLazySingleton<NewsRemoteDataSource>(
//   () => NewsRemoteDataSourceImpl(getIt<Dio>()),
// );
// getIt.registerLazySingleton<NewsRepo>(
//   () => NewsRepoImpl(getIt<NewsRemoteDataSource>()),
// );
// getIt.registerLazySingleton<GetNewsArticlesUseCase>(
//   () => GetNewsArticlesUseCase(getIt<NewsRepo>()),
// );
// getIt.registerFactory<NewsBloc>(
//   () => NewsBloc(getIt<GetNewsArticlesUseCase>()),
// );
// class _ManualModule extends AppModule {}
