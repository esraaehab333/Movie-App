import 'package:equatable/equatable.dart';
import 'package:move_app/core/utils/enum.dart';
import 'package:move_app/tv/domain/entities/tv_detail.dart';
import 'package:move_app/tv/domain/entities/tv_show.dart';

class TvDetailsState extends Equatable {
  final TvDetail? tvDetail;
  final RequestState tvDetailState;
  final String tvDetailMessage;
  final List<TvShow> recommendations;
  final RequestState recommendationsState;
  final String recommendationsMessage;

  const TvDetailsState({
    this.tvDetail,
    this.tvDetailState = RequestState.loading,
    this.tvDetailMessage = '',
    this.recommendations = const [],
    this.recommendationsState = RequestState.loading,
    this.recommendationsMessage = '',
  });

  TvDetailsState copyWith({
    TvDetail? tvDetail,
    RequestState? tvDetailState,
    String? tvDetailMessage,
    List<TvShow>? recommendations,
    RequestState? recommendationsState,
    String? recommendationsMessage,
  }) {
    return TvDetailsState(
      tvDetail: tvDetail ?? this.tvDetail,
      tvDetailState: tvDetailState ?? this.tvDetailState,
      tvDetailMessage: tvDetailMessage ?? this.tvDetailMessage,
      recommendations: recommendations ?? this.recommendations,
      recommendationsState: recommendationsState ?? this.recommendationsState,
      recommendationsMessage:
          recommendationsMessage ?? this.recommendationsMessage,
    );
  }

  @override
  List<Object?> get props => [
        tvDetail,
        tvDetailState,
        tvDetailMessage,
        recommendations,
        recommendationsState,
        recommendationsMessage,
      ];
}
