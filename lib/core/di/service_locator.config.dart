// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:news_app/core/di/service_locator.dart' as _i532;
import 'package:news_app/news/data/data_source/remote/api/news_remote_data_source.dart'
    as _i337;
import 'package:news_app/news/data/data_source/remote/impl/news_remote_data_source_impl.dart'
    as _i857;
import 'package:news_app/news/data/repo_impl/news_repo_impl.dart' as _i818;
import 'package:news_app/news/domain/repo/news_repo.dart' as _i51;
import 'package:news_app/news/domain/usecase/get_news_articles_use_case.dart'
    as _i196;
import 'package:news_app/news/ui/bloc/news_bloc.dart' as _i267;
import 'package:talker_flutter/talker_flutter.dart' as _i207;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.singleton<_i207.Talker>(() => appModule.talker);
    gh.singleton<_i361.Dio>(() => appModule.dio());
    gh.lazySingleton<_i337.NewsRemoteDataSource>(
      () => _i857.NewsRemoteDataSourceImpl(dio: gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i51.NewsRepo>(
      () => _i818.NewsRepoImpl(dataSource: gh<_i337.NewsRemoteDataSource>()),
    );
    gh.lazySingleton<_i196.GetNewsArticlesUseCase>(
      () => _i196.GetNewsArticlesUseCase(repo: gh<_i51.NewsRepo>()),
    );
    gh.factory<_i267.NewsBloc>(
      () => _i267.NewsBloc(
        getNewsArticlesUseCase: gh<_i196.GetNewsArticlesUseCase>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i532.AppModule {}
