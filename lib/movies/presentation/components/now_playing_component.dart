import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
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
                    items: state.nowPlayingMovies.map(
                      (item) {
                        return _HeroSlideItem(movie: item);
                      },
                    ).toList(),
                  ),
                  const SizedBox(height: 10.0),
                  _CarouselIndicators(
                    count: state.nowPlayingMovies.length,
                    currentIndex: _currentIndex,
                  ),
                ],
              ),
            );
          case RequestState.error:
            return SizedBox(
              height: 200.0,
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
                    color: const Color(0xFF194941),
                    child: const Icon(Icons.movie, size: 60, color: Colors.white24),
                  ),
                )
              else
                Container(
                  color: const Color(0xFF194941),
                  child: const Icon(Icons.movie, size: 60, color: Colors.white24),
                ),

              // Gradient Overlay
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

              // Details Content matching Screenshot 3
              Positioned(
                bottom: 20.0,
                left: 20.0,
                right: 20.0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // FEATURED Tag Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10.0, vertical: 4.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFB800),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Text(
                        'FEATURED',
                        style: GoogleFonts.poppins(
                          fontSize: 10.0,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8.0),

                    // Title
                    Text(
                      movie.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 24.0,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4.0),

                    // Info row: Rating, Year, Subtitle
                    Row(
                      children: [
                        if (movie.voteAverage > 0) ...[
                          const Icon(Icons.star_rounded,
                              color: Color(0xFFFFB800), size: 16),
                          const SizedBox(width: 4),
                          Text(
                            movie.voteAverage.toStringAsFixed(1),
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '·',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.6),
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        if (year.isNotEmpty) ...[
                          Text(
                            year,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8),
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
            color: isActive ? const Color(0xFFFF5636) : Colors.white24,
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Shimmer.fromColors(
        baseColor: const Color(0xFF1B1B22),
        highlightColor: const Color(0xFF2A2A35),
        child: Container(
          height: 220.0,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(24.0),
          ),
        ),
      ),
    );
  }
}
