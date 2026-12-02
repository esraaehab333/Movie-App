import 'package:get_it/get_it.dart';
import 'package:move_app/movies/data/datasource/movie_remote_data_source.dart';
import 'package:move_app/movies/data/repository/movies_repository.dart';
import 'package:move_app/movies/domain/repository/base_movies_repo.dart';
import 'package:move_app/movies/domain/usecase/get_movie_details_usecase.dart';
import 'package:move_app/movies/domain/usecase/get_now_playing_movies_usecase.dart';
import 'package:move_app/movies/domain/usecase/get_popular_movie_usecase.dart';
import 'package:move_app/movies/domain/usecase/get_recommendation_usecase.dart';
import 'package:move_app/movies/domain/usecase/get_top_rated_movies_usecase.dart';
import 'package:move_app/movies/presentation/controller/movie_details_bloc.dart';
import 'package:move_app/movies/presentation/controller/movies_bloc.dart';
import 'package:move_app/tv/data/datasource/tv_remote_data_source.dart';
import 'package:move_app/tv/data/repository/tv_repository.dart';
import 'package:move_app/tv/domain/repository/base_tv_repo.dart';
import 'package:move_app/tv/presentation/controller/tv_bloc.dart';
import 'package:move_app/tv/presentation/controller/tv_details_bloc.dart';
import '../../tv/domain/usecase/get_airing_today_tv_usecase.dart';
import '../../tv/domain/usecase/get_popular_tv_usecase.dart';
import '../../tv/domain/usecase/get_top_rated_tv_usecase.dart';
import '../../tv/domain/usecase/get_tv_details_usecase.dart';
import '../../tv/domain/usecase/get_tv_recommendations_usecase.dart';

final sl = GetIt.instance;

class ServicesLocator {
  void init() {
    // MOVIES BLOC
    sl.registerFactory(() => MoviesBloc(sl(), sl(), sl()));
    sl.registerFactory(() => MovieDetailsBloc(sl(), sl()));

    // MOVIES USE CASES
    sl.registerLazySingleton(
        () => GetNowPlayingMoviesUseCase(baseMoviesRepo: sl()));
    sl.registerLazySingleton(
        () => GetPopularMovieUseCase(baseMoviesRepo: sl()));
    sl.registerLazySingleton(
        () => GetTopRatedMoviesUseCase(baseMoviesRepo: sl()));
    sl.registerLazySingleton(
        () => GetMovieDetailsUseCase(baseMoviesRepo: sl()));
    sl.registerLazySingleton(() => GetRecommendationUseCase(sl()));

    // MOVIES REPOSITORY
    sl.registerLazySingleton<BaseMoviesRepo>(
        () => MoviesRepository(baseMovieRemoteDataSource: sl()));

    // MOVIES DATA SOURCE
    sl.registerLazySingleton<BaseMovieRemoteDataSource>(
        () => MovieRemoteDataSource());

    // TV BLOC
    sl.registerFactory(() => TvBloc(sl(), sl(), sl()));
    sl.registerFactory(() => TvDetailsBloc(sl(), sl()));

    // TV USE CASES
    sl.registerLazySingleton(() => GetAiringTodayTvUseCase(sl()));
    sl.registerLazySingleton(() => GetPopularTvUseCase(sl()));
    sl.registerLazySingleton(() => GetTopRatedTvUseCase(sl()));
    sl.registerLazySingleton(() => GetTvDetailsUseCase(sl()));
    sl.registerLazySingleton(() => GetTvRecommendationsUseCase(sl()));

    // TV REPOSITORY
    sl.registerLazySingleton<BaseTvRepo>(
        () => TvRepository(baseTvRemoteDataSource: sl()));

    // TV DATA SOURCE
    sl.registerLazySingleton<BaseTvRemoteDataSource>(
        () => TvRemoteDataSource());
  }
}
