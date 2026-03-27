import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movie_provider.dart';

class MoviesGrid extends StatelessWidget {
  const MoviesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MovieProvider>();

    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.error != null) {
      return Center(child: Text(provider.error!));
    }

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.all(8),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate((context, index) {
              final movie = provider.movies[index];
              final posterUrl = (movie.posterPath?.isNotEmpty ?? false)
                  ? 'https://image.tmdb.org/t/p/w500${movie.posterPath}'
                  : '';
              return GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/details', arguments: movie);
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: posterUrl.isNotEmpty
                      ? Image.network(posterUrl, fit: BoxFit.cover)
                      : Container(
                          color: Color(0xFF2A2A2A),
                          alignment: Alignment.center,
                          child: Text(
                            movie.title,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                ),
              );
            }, childCount: provider.movies.length),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.7,
            ),
          ),
        ),
        if (!provider.isSearching)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: ElevatedButton(
                  onPressed: provider.isLoading
                      ? null
                      : () => provider.addMoreMovies(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF2A2A2A),
                  ),
                  child: provider.isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text(
                          "Voir plus",
                          style: TextStyle(color: Colors.white),
                        ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
