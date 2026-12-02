import 'package:equatable/equatable.dart';

class Recommendation extends Equatable {
  final int id;
  final String? backdropPath;
  final String? posterPath;
  final String? title;
  final double? voteAverage;

  const Recommendation({
    required this.id,
    this.backdropPath,
    this.posterPath,
    this.title,
    this.voteAverage,
  });

  @override
  List<Object?> get props => [id, backdropPath, posterPath, title, voteAverage];
}
