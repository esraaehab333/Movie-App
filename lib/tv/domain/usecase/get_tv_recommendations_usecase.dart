import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:move_app/core/error/failure.dart';
import 'package:move_app/core/usecase/base_usecase.dart';
import 'package:move_app/tv/domain/entities/tv_show.dart';
import 'package:move_app/tv/domain/repository/base_tv_repo.dart';

class GetTvRecommendationsUseCase
    extends BaseUseCase<List<TvShow>, TvRecommendationParameters> {
  final BaseTvRepo baseTvRepo;

  GetTvRecommendationsUseCase(this.baseTvRepo);

  @override
  Future<Either<Failure, List<TvShow>>> call(
      TvRecommendationParameters para) async {
    return await baseTvRepo.getTvShowRecommendations(para.id);
  }
}

class TvRecommendationParameters extends Equatable {
  final int id;

  const TvRecommendationParameters({required this.id});

  @override
  List<Object?> get props => [id];
}
