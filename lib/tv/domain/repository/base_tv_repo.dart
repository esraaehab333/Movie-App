import 'package:dartz/dartz.dart';
import 'package:move_app/core/error/failure.dart';
import 'package:move_app/tv/domain/entities/tv_detail.dart';
import 'package:move_app/tv/domain/entities/tv_show.dart';

abstract class BaseTvRepo {
  Future<Either<Failure, List<TvShow>>> getAiringTodayTvShows();
  Future<Either<Failure, List<TvShow>>> getPopularTvShows();
  Future<Either<Failure, List<TvShow>>> getTopRatedTvShows();
  Future<Either<Failure, TvDetail>> getTvShowDetails(int tvId);
  Future<Either<Failure, List<TvShow>>> getTvShowRecommendations(int tvId);
}
