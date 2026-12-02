import 'package:move_app/tv/domain/entities/tv_show.dart';

class TvShowModel extends TvShow {
  const TvShowModel({
    required super.id,
    required super.name,
    super.backdropPath,
    super.posterPath,
    required super.genreIds,
    required super.overview,
    required super.voteAverage,
    required super.firstAirDate,
  });

  factory TvShowModel.fromJson(Map<String, dynamic> json) => TvShowModel(
        id: json["id"] ?? 0,
        name: json["name"] ?? json["original_name"] ?? "",
        backdropPath: json["backdrop_path"],
        posterPath: json["poster_path"],
        genreIds: json["genre_ids"] != null
            ? List<int>.from(json["genre_ids"].map((e) => e))
            : [],
        overview: json["overview"] ?? "",
        voteAverage: (json["vote_average"] as num?)?.toDouble() ?? 0.0,
        firstAirDate: json["first_air_date"] ?? "",
      );
}
