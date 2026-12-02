import 'package:equatable/equatable.dart';

abstract class TvEvents extends Equatable {
  const TvEvents();

  @override
  List<Object?> get props => [];
}

class GetAiringTodayTvEvent extends TvEvents {}

class GetPopularTvEvent extends TvEvents {}

class GetTopRatedTvEvent extends TvEvents {}
