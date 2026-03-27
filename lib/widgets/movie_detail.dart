import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/movie.dart';
import '../providers/movie_provider.dart';

class MovieDetail extends StatelessWidget {
  final Movie movie;

  const MovieDetail({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MovieProvider>();

    if (provider.isDetailLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.detailError != null) {
      return Center(child: Text(provider.detailError!));
    }

    return Container(
      color: const Color(0xFF121212),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // BACKDROP
          if (movie.backdropPath != null)
            SizedBox(
              height: 220,
              width: double.infinity,
              child: Image.network(
                'https://image.tmdb.org/t/p/w780${movie.backdropPath}',
                fit: BoxFit.cover,
              ),
            ),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TITRE
                Text(
                  movie.title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 8),

                // LIGNE INFOS (année, durée, adult)
                Row(
                  children: [
                    if (movie.releaseDate != null)
                      Text(
                        movie.releaseYear,
                        style: const TextStyle(color: Colors.grey),
                      ),

                    const SizedBox(width: 12),

                    if (movie.runtime != null)
                      Text(
                        movie.formattedRuntime,
                        style: const TextStyle(color: Colors.grey),
                      ),

                    const SizedBox(width: 12),

                    if (movie.adult)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          "18+",
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 12),

                // GENRES
                if (movie.genres != null)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: movie.genres!
                        .map(
                          (genre) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey[800],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              genre,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),

                const SizedBox(height: 16),

                // DESCRIPTION
                Text(
                  movie.overview,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
