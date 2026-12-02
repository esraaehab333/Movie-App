import 'package:equatable/equatable.dart';

class TvShow extends Equatable {
  final int id;
  final String name;
  final String? backdropPath;
  final String? posterPath;
  final List<int> genreIds;
  final String overview;
  final double voteAverage;
  final String firstAirDate;

  const TvShow({
    required this.id,
    required this.name,
    this.backdropPath,
    this.posterPath,
    required this.genreIds,
    required this.overview,
    required this.voteAverage,
    required this.firstAirDate,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        backdropPath,
        posterPath,
        genreIds,
        overview,
        voteAverage,
        firstAirDate,
      ];
}
