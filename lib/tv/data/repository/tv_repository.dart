import 'package:dartz/dartz.dart';
import 'package:move_app/core/error/exception.dart';
import 'package:move_app/core/error/failure.dart';
import 'package:move_app/tv/data/datasource/tv_remote_data_source.dart';
import 'package:move_app/tv/domain/entities/tv_detail.dart';
import 'package:move_app/tv/domain/entities/tv_show.dart';
import 'package:move_app/tv/domain/repository/base_tv_repo.dart';

class TvRepository extends BaseTvRepo {
  final BaseTvRemoteDataSource baseTvRemoteDataSource;

  TvRepository({required this.baseTvRemoteDataSource});

  @override
  Future<Either<Failure, List<TvShow>>> getAiringTodayTvShows() async {
    try {
      final result = await baseTvRemoteDataSource.getAiringTodayTvShows();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMsg));
    }
  }

  @override
  Future<Either<Failure, List<TvShow>>> getPopularTvShows() async {
    try {
      final result = await baseTvRemoteDataSource.getPopularTvShows();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMsg));
    }
  }

  @override
  Future<Either<Failure, List<TvShow>>> getTopRatedTvShows() async {
    try {
      final result = await baseTvRemoteDataSource.getTopRatedTvShows();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMsg));
    }
  }

  @override
  Future<Either<Failure, TvDetail>> getTvShowDetails(int tvId) async {
    try {
      final result = await baseTvRemoteDataSource.getTvShowDetails(tvId);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMsg));
    }
  }

  @override
  Future<Either<Failure, List<TvShow>>> getTvShowRecommendations(int tvId) async {
    try {
      final result = await baseTvRemoteDataSource.getTvShowRecommendations(tvId);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.statusMsg));
    }
  }
}
