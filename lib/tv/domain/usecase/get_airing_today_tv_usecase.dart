import 'package:dartz/dartz.dart';
import 'package:move_app/core/error/failure.dart';
import 'package:move_app/core/usecase/base_usecase.dart';
import 'package:move_app/tv/domain/entities/tv_show.dart';
import 'package:move_app/tv/domain/repository/base_tv_repo.dart';

class GetAiringTodayTvUseCase extends BaseUseCase<List<TvShow>, NoParameters> {
  final BaseTvRepo baseTvRepo;

  GetAiringTodayTvUseCase(this.baseTvRepo);

  @override
  Future<Either<Failure, List<TvShow>>> call(NoParameters para) async {
    return await baseTvRepo.getAiringTodayTvShows();
  }
}
