import 'package:equatable/equatable.dart';
import 'package:move_app/core/utils/enum.dart';
import 'package:move_app/tv/domain/entities/tv_show.dart';

class TvStates extends Equatable {
  final List<TvShow> airingTodayTvShows;
  final String airingTodayMessage;
  final RequestState airingTodayState;
  final List<TvShow> popularTvShows;
  final String popularMessage;
  final RequestState popularState;
  final List<TvShow> topRatedTvShows;
  final String topRatedMessage;
  final RequestState topRatedState;

  const TvStates({
    this.airingTodayTvShows = const [],
    this.airingTodayMessage = "",
    this.airingTodayState = RequestState.loading,
    this.popularTvShows = const [],
    this.popularMessage = "",
    this.popularState = RequestState.loading,
    this.topRatedTvShows = const [],
    this.topRatedMessage = "",
    this.topRatedState = RequestState.loading,
  });

  TvStates copyWith({
    List<TvShow>? airingTodayTvShows,
    String? airingTodayMessage,
    RequestState? airingTodayState,
    List<TvShow>? popularTvShows,
    String? popularMessage,
    RequestState? popularState,
    List<TvShow>? topRatedTvShows,
    String? topRatedMessage,
    RequestState? topRatedState,
  }) {
    return TvStates(
      airingTodayTvShows: airingTodayTvShows ?? this.airingTodayTvShows,
      airingTodayMessage: airingTodayMessage ?? this.airingTodayMessage,
      airingTodayState: airingTodayState ?? this.airingTodayState,
      popularTvShows: popularTvShows ?? this.popularTvShows,
      popularMessage: popularMessage ?? this.popularMessage,
      popularState: popularState ?? this.popularState,
      topRatedTvShows: topRatedTvShows ?? this.topRatedTvShows,
      topRatedMessage: topRatedMessage ?? this.topRatedMessage,
      topRatedState: topRatedState ?? this.topRatedState,
    );
  }

  @override
  List<Object?> get props => [
        airingTodayTvShows,
        airingTodayMessage,
        airingTodayState,
        popularTvShows,
        popularMessage,
        popularState,
        topRatedTvShows,
        topRatedMessage,
        topRatedState,
      ];
}
