import 'package:dartz/dartz.dart';
import 'package:move_app/core/error/failure.dart';
import 'package:move_app/core/usecase/base_usecase.dart';
import 'package:move_app/movies/domain/entities/movie.dart';
import 'package:move_app/movies/domain/repository/base_movies_repo.dart';

class GetPopularMovieUseCase extends BaseUseCase<List<Movie>, NoParameters> {
  final BaseMoviesRepo baseMoviesRepo;

  GetPopularMovieUseCase({required this.baseMoviesRepo});

  @override
  Future<Either<Failure, List<Movie>>> call(NoParameters para) async {
    return await baseMoviesRepo.getPopularMovies();
  }
}
