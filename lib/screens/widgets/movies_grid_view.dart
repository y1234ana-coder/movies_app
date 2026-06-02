import 'package:flutter/material.dart';
import 'package:movies_app/common/data/mock_movies_data.dart';
import 'package:movies_app/screens/widgets/movie_grid_card.dart';

class MoviesGridView extends StatelessWidget {
  final List<MockMovieItem> movies;

  const MoviesGridView({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.55,
      ),
      itemCount: movies.length,
      itemBuilder: (context, index) {
        return MovieGridCard(movie: movies[index]);
      },
    );
  }
}
