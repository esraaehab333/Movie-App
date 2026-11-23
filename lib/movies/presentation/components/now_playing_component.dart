import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:move_app/core/utils/app_constances.dart';
import 'package:move_app/core/utils/enum.dart';
import 'package:move_app/movies/domain/entities/movie.dart';
import 'package:move_app/movies/presentation/controller/movies_bloc.dart';
import 'package:move_app/movies/presentation/controller/movies_states.dart';
import 'package:move_app/movies/presentation/screens/movie_detail_screen.dart';
import 'package:shimmer/shimmer.dart';

class NowPlayingComponent extends StatefulWidget {
  const NowPlayingComponent({super.key});

  @override
  State<NowPlayingComponent> createState() => _NowPlayingComponentState();
}

class _NowPlayingComponentState extends State<NowPlayingComponent> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MoviesBloc, MoviesStates>(
      buildWhen: (previous, current) =>
          previous.nowPlayingState != current.nowPlayingState,
      builder: (context, state) {
        switch (state.nowPlayingState) {
          case RequestState.loading:
            return const _NowPlayingLoadingWidget();
          case RequestState.loaded:
            if (state.nowPlayingMovies.isEmpty) {
              return const SizedBox.shrink();
            }
            return FadeIn(
              duration: const Duration(milliseconds: 500),
              child: Stack(
                children: [
                  CarouselSlider(
                    options: CarouselOptions(
                      height: 460.0,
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
                    items: state.nowPlayingMovies.map(
                      (item) {
                        return _HeroSlideItem(movie: item);
                      },
                    ).toList(),
                  ),
                  Positioned(
                    bottom: 12.0,
                    left: 0,
                    right: 0,
                    child: _CarouselIndicators(
                      count: state.nowPlayingMovies.length,
                      currentIndex: _currentIndex,
                    ),
                  ),
                ],
              ),
            );
          case RequestState.error:
            return SizedBox(
              height: 400.0,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline,
                        color: Colors.redAccent, size: 40),
                    const SizedBox(height: 8),
                    Text(
                      state.nowPlayingMessage,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            );
        }
      },
    );
  }
}

class _HeroSlideItem extends StatelessWidget {
  final Movie movie;

  const _HeroSlideItem({required this.movie});

  @override
  Widget build(BuildContext context) {
    final imagePath = movie.backdropPath ?? movie.posterPath;
    final year = movie.releaseDate.isEmpty
        ? ''
        : movie.releaseDate.split('-')[0];

    return GestureDetector(
      key: const Key('openMovieMinimalDetail'),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailScreen(id: movie.id),
          ),
        );
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          if (imagePath != null && imagePath.isNotEmpty)
            CachedNetworkImage(
              imageUrl: ApiConstance.imageUrl(imagePath),
              fit: BoxFit.cover,
              placeholder: (context, url) => Shimmer.fromColors(
                baseColor: const Color(0xFF1B1B22),
                highlightColor: const Color(0xFF2A2A35),
                child: Container(color: Colors.black),
              ),
              errorWidget: (context, url, error) => Container(
                color: const Color(0xFF1B1B22),
                child: const Icon(Icons.movie, size: 60, color: Colors.white24),
              ),
            )
          else
            Container(
              color: const Color(0xFF1B1B22),
              child: const Icon(Icons.movie, size: 60, color: Colors.white24),
            ),

          // Gradient Overlays
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.6),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.4),
                  const Color(0xFF101014),
                ],
                stops: const [0.0, 0.25, 0.65, 1.0],
              ),
            ),
          ),

          // Content Details
          Positioned(
            bottom: 32.0,
            left: 20.0,
            right: 20.0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Tag badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10.0, vertical: 4.0),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE50914).withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.play_circle_fill,
                        color: Colors.white,
                        size: 14.0,
                      ),
                      const SizedBox(width: 5.0),
                      Text(
                        'NOW PLAYING'.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 11.0,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10.0),

                // Movie Title
                Text(
                  movie.title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 24.0,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.2,
                    shadows: [
                      Shadow(
                        blurRadius: 10.0,
                        color: Colors.black,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8.0),

                // Info Pills (Rating & Year)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (movie.voteAverage > 0) ...[
                      const Icon(Icons.star_rounded,
                          color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        movie.voteAverage.toStringAsFixed(1),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    if (year.isNotEmpty) ...[
                      Container(
                        width: 4,
                        height: 4,
                        decoration: const BoxDecoration(
                          color: Colors.white54,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        year,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 14.0),

                // Action Button
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 18.0, vertical: 8.0),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(20.0),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.info_outline, color: Colors.white, size: 16),
                      SizedBox(width: 6),
                      Text(
                        'Movie Details',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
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
    // Display up to 8 dots max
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
            color: isActive ? const Color(0xFFE50914) : Colors.white24,
            borderRadius: BorderRadius.circular(3.0),
          ),
        );
      }),
    );
  }
}

class _NowPlayingLoadingWidget extends StatelessWidget {
  const _NowPlayingLoadingWidget();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFF1B1B22),
      highlightColor: const Color(0xFF2A2A35),
      child: Container(
        height: 460.0,
        color: Colors.black,
      ),
    );
  }
}
