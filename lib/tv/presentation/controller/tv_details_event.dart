import 'package:equatable/equatable.dart';

abstract class TvDetailsEvent extends Equatable {
  const TvDetailsEvent();

  @override
  List<Object?> get props => [];
}

class GetTvDetailsEvent extends TvDetailsEvent {
  final int id;

  const GetTvDetailsEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class GetTvRecommendationsEvent extends TvDetailsEvent {
  final int id;

  const GetTvRecommendationsEvent(this.id);

  @override
  List<Object?> get props => [id];
}
