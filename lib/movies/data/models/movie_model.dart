import 'package:move_app/movies/domain/entities/movie.dart';

class MovieModel extends Movie {
  const MovieModel({
    required super.id,
    required super.title,
    super.backdropPath,
    super.posterPath,
    required super.genreIds,
    required super.overview,
    required super.voteAverage,
    required super.releaseDate,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) => MovieModel(
        id: json["id"] ?? 0,
        title: json["title"] ?? "",
        backdropPath: json["backdrop_path"],
        posterPath: json["poster_path"],
        genreIds: json["genre_ids"] != null
            ? List<int>.from(json["genre_ids"].map((e) => e))
            : [],
        overview: json["overview"] ?? "",
        voteAverage: (json["vote_average"] as num?)?.toDouble() ?? 0.0,
        releaseDate: json["release_date"] ?? "",
      );
}
