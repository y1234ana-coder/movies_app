import 'package:flutter/material.dart';
import 'package:movies_app/models/List_movies.dart';
import 'package:movies_app/screens/widgets/network_movie_grid_card.dart';

class NetworkMoviesGridView extends StatelessWidget {
  final List<Movies> movies;

  const NetworkMoviesGridView({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom +
            kBottomNavigationBarHeight +
            16,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.55,
      ),
      itemCount: movies.length,
      itemBuilder: (context, index) {
        return NetworkMovieGridCard(movie: movies[index]);
      },
    );
  }
}
