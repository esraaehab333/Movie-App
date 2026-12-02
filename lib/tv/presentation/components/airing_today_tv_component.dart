import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:move_app/core/utils/app_colors.dart';
import 'package:move_app/core/utils/app_constances.dart';
import 'package:move_app/core/utils/enum.dart';
import 'package:move_app/tv/domain/entities/tv_show.dart';
import 'package:move_app/tv/presentation/controller/tv_bloc.dart';
import 'package:move_app/tv/presentation/controller/tv_states.dart';
import 'package:move_app/tv/presentation/screens/tv_detail_screen.dart';
import 'package:shimmer/shimmer.dart';

class AiringTodayTvComponent extends StatefulWidget {
  const AiringTodayTvComponent({super.key});

  @override
  State<AiringTodayTvComponent> createState() =>
      _AiringTodayTvComponentState();
}

class _AiringTodayTvComponentState extends State<AiringTodayTvComponent> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TvBloc, TvStates>(
      buildWhen: (previous, current) =>
          previous.airingTodayState != current.airingTodayState,
      builder: (context, state) {
        switch (state.airingTodayState) {
          case RequestState.loading:
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Shimmer.fromColors(
                baseColor: AppColors.shimmerBase,
                highlightColor: AppColors.shimmerHighlight,
                child: Container(
                  height: 220.0,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(24.0),
                  ),
                ),
              ),
            );
          case RequestState.loaded:
            if (state.airingTodayTvShows.isEmpty) {
              return const SizedBox.shrink();
            }
            return FadeIn(
              duration: const Duration(milliseconds: 500),
              child: Column(
                children: [
                  CarouselSlider(
                    options: CarouselOptions(
                      height: 220.0,
                      viewportFraction: 1.0,
                      autoPlay: true,
                      autoPlayInterval: const Duration(seconds: 5),
                      autoPlayAnimationDuration:
                          const Duration(milliseconds: 800),
                      onPageChanged: (index, reason) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                    ),
                    items: state.airingTodayTvShows.map(
                      (item) {
                        return _TvHeroSlideItem(tvShow: item);
                      },
                    ).toList(),
                  ),
                  const SizedBox(height: 10.0),
                  _CarouselIndicators(
                    count: state.airingTodayTvShows.length,
                    currentIndex: _currentIndex,
                  ),
                ],
              ),
            );
          case RequestState.error:
            return SizedBox(
              height: 200.0,
              child: Center(
                child: Text(
                  state.airingTodayMessage,
                  style: const TextStyle(color: AppColors.textMuted),
                ),
              ),
            );
        }
      },
    );
  }
}

class _TvHeroSlideItem extends StatelessWidget {
  final TvShow tvShow;

  const _TvHeroSlideItem({required this.tvShow});

  @override
  Widget build(BuildContext context) {
    final imagePath = tvShow.backdropPath ?? tvShow.posterPath;
    final year = tvShow.firstAirDate.isEmpty
        ? ''
        : tvShow.firstAirDate.split('-')[0];

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TvDetailScreen(id: tvShow.id),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.4),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24.0),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (imagePath != null && imagePath.isNotEmpty)
                CachedNetworkImage(
                  imageUrl: ApiConstance.imageUrl(imagePath),
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Shimmer.fromColors(
                    baseColor: AppColors.shimmerBase,
                    highlightColor: AppColors.shimmerHighlight,
                    child: Container(color: Colors.black),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: const Color(0xFF7A2938),
                    child: const Icon(Icons.tv, size: 60, color: Colors.white24),
                  ),
                )
              else
                Container(
                  color: const Color(0xFF7A2938),
                  child: const Icon(Icons.tv, size: 60, color: Colors.white24),
                ),

              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.3),
                      Colors.black.withValues(alpha: 0.75),
                    ],
                  ),
                ),
              ),

              Positioned(
                bottom: 20.0,
                left: 20.0,
                right: 20.0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10.0, vertical: 4.0),
                      decoration: BoxDecoration(
                        color: AppColors.gold,
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Text(
                        'FEATURED TV',
                        style: GoogleFonts.poppins(
                          fontSize: 10.0,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8.0),

                    Text(
                      tvShow.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 24.0,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textWhite,
                      ),
                    ),
                    const SizedBox(height: 4.0),

                    Row(
                      children: [
                        if (tvShow.voteAverage > 0) ...[
                          const Icon(Icons.star_rounded,
                              color: AppColors.gold, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            tvShow.voteAverage.toStringAsFixed(1),
                            style: GoogleFonts.poppins(
                              color: AppColors.textWhite,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '·',
                            style: TextStyle(
                              color: AppColors.textSubtle,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        if (year.isNotEmpty) ...[
                          Text(
                            year,
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CarouselIndicators extends StatelessWidget {
  final int count;
  final int currentIndex;

  const _CarouselIndicators({
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    if (count <= 1) return const SizedBox.shrink();
    final displayCount = count > 8 ? 8 : count;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(displayCount, (index) {
        final isActive = index == (currentIndex % displayCount);
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 3.0),
          width: isActive ? 20.0 : 6.0,
          height: 6.0,
          decoration: BoxDecoration(
            color: isActive ? AppColors.primaryAccent : Colors.white24,
            borderRadius: BorderRadius.circular(3.0),
          ),
        );
      }),
    );
  }
}
