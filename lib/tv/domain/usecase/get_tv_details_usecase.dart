import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:move_app/core/error/failure.dart';
import 'package:move_app/core/usecase/base_usecase.dart';
import 'package:move_app/tv/domain/entities/tv_detail.dart';
import 'package:move_app/tv/domain/repository/base_tv_repo.dart';

class GetTvDetailsUseCase extends BaseUseCase<TvDetail, TvDetailsParameters> {
  final BaseTvRepo baseTvRepo;

  GetTvDetailsUseCase(this.baseTvRepo);

  @override
  Future<Either<Failure, TvDetail>> call(TvDetailsParameters para) async {
    return await baseTvRepo.getTvShowDetails(para.id);
  }
}

class TvDetailsParameters extends Equatable {
  final int id;

  const TvDetailsParameters({required this.id});

  @override
  List<Object?> get props => [id];
}
