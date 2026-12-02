import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:move_app/core/services/services_locator.dart';
import 'package:move_app/core/utils/app_colors.dart';
import 'package:move_app/movies/presentation/components/now_playing_component.dart';
import 'package:move_app/movies/presentation/components/popular_component.dart';
import 'package:move_app/movies/presentation/components/top_rated_component.dart';
import 'package:move_app/movies/presentation/controller/movies_bloc.dart';
import 'package:move_app/movies/presentation/controller/movies_events.dart';

class MainMoviesScreen extends StatefulWidget {
  const MainMoviesScreen({super.key});

  @override
  State<MainMoviesScreen> createState() => _MainMoviesScreenState();
}

class _MainMoviesScreenState extends State<MainMoviesScreen> {
  int _selectedCategoryIndex = 0;
  final List<String> _categories = ['Now playing', 'Popular', 'Top rated'];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MoviesBloc>()
        ..add(GetNowPlayingMoviesEvent())
        ..add(GetPopularMoviesEvent())
        ..add(GetTopRatedMoviesEvent()),
      child: Scaffold(
        backgroundColor: AppColors.primaryBg,
        body: SafeArea(
          child: SingleChildScrollView(
            key: const Key('movieScrollView'),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header: "Good evening", "What to watch", Bell Icon
                Padding(
                  padding: const EdgeInsets.fromLTRB(20.0, 16.0, 20.0, 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Good evening',
                            style: TextStyle(
                              fontSize: 13.0,
                              color: AppColors.textSubtle,
                            ),
                          ),
                          const SizedBox(height: 2.0),
                          Text(
                            'What to watch',
                            style: GoogleFonts.poppins(
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textWhite,
                            ),
                          ),
                        ],
                      ),
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: AppColors.cardBg,
                        child: IconButton(
                          icon: const Icon(
                            Icons.notifications_none_rounded,
                            color: AppColors.textWhite,
                            size: 20,
                          ),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ),

                // Filter Category Chips
                SizedBox(
                  height: 38.0,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 10.0),
                    itemBuilder: (context, index) {
                      final isSelected = _selectedCategoryIndex == index;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedCategoryIndex = index;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 8.0),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primaryAccent
                                : AppColors.cardBg,
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          child: Text(
                            _categories[index],
                            style: TextStyle(
                              color: isSelected
                                  ? AppColors.textWhite
                                  : AppColors.textMuted,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              fontSize: 13.0,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16.0),

                // Featured Hero Slider (Now Playing Component)
                const NowPlayingComponent(),

                // Trending Today Section Header
                _SectionHeader(
                  title: 'Trending today',
                  onSeeMoreTap: () {},
                ),
                const PopularComponent(),

                // Top Rated Section Header
                _SectionHeader(
                  title: 'Top rated',
                  onSeeMoreTap: () {},
                ),
                const TopRatedComponent(),
                const SizedBox(height: 60.0),
              ],
            ),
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textWhite,
            ),
          ),
          InkWell(
            onTap: onSeeMoreTap,
            borderRadius: BorderRadius.circular(8.0),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.0, vertical: 4.0),
              child: Text(
                'See all',
                style: TextStyle(
                  color: AppColors.primaryAccent,
                  fontSize: 13.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
