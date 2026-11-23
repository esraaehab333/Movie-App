import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:move_app/core/services/services_locator.dart';
import 'package:move_app/movies/presentation/components/now_playing_component.dart';
import 'package:move_app/movies/presentation/components/popular_component.dart';
import 'package:move_app/movies/presentation/components/top_rated_component.dart';
import 'package:move_app/movies/presentation/controller/movies_bloc.dart';
import 'package:move_app/movies/presentation/controller/movies_events.dart';

class MainMoviesScreen extends StatelessWidget {
  const MainMoviesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MoviesBloc>()
        ..add(GetNowPlayingMoviesEvent())
        ..add(GetPopularMoviesEvent())
        ..add(GetTopRatedMoviesEvent()),
      child: Scaffold(
        body: SingleChildScrollView(
          key: const Key('movieScrollView'),
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const NowPlayingComponent(),
              _SectionHeader(
                title: 'Popular Movies',
                onSeeMoreTap: () {
                  // See More Popular Movies
                },
              ),
              const PopularComponent(),
              _SectionHeader(
                title: 'Top Rated',
                onSeeMoreTap: () {
                  // See More Top Rated Movies
                },
              ),
              const TopRatedComponent(),
              const SizedBox(height: 40.0),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onSeeMoreTap;

  const _SectionHeader({
    required this.title,
    required this.onSeeMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFFE50914);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 4.0,
                height: 20.0,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
              const SizedBox(width: 8.0),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.15,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          InkWell(
            onTap: onSeeMoreTap,
            borderRadius: BorderRadius.circular(8.0),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'See More',
                    style: TextStyle(
                      color: Color(0xFFE50914),
                      fontSize: 13.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 4.0),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 12.0,
                    color: Color(0xFFE50914),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
