import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/api_service.dart';

class MovieProvider extends ChangeNotifier {
  final ApiService apiService;

  MovieProvider(this.apiService);

  // ------------------ LISTE DE FILMS ------------------
  List<Movie> _movies = [];
  List<Movie> get movies => _movies;

  bool isLoading = false;
  bool isSearching = false;
  String? error;
  int _currentPage = 1;

  // Récupère une liste de films
  Future<void> fetchMovies() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final List<dynamic> fetchedJson = await apiService.fetchMovies(page: 1);

      _movies = fetchedJson.map((json) => Movie.fromJson(json)).toList();
      _currentPage = 1;
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  // Ajoute des films à la liste
  Future<void> addMoreMovies() async {
    if (isLoading) return;

    isLoading = true;
    notifyListeners();

    try {
      final nextPage = _currentPage + 1;

      final List<dynamic> fetchedJson = await apiService.fetchMovies(
        page: nextPage,
      );

      final newMovies = fetchedJson
          .map((json) => Movie.fromJson(json))
          .toList();

      _movies.addAll(newMovies);
      _currentPage = nextPage;
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  // Recherche de films par texte
  Future<void> searchMovies(String query) async {
    if (query.isEmpty) return;

    isSearching = true;
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final List<dynamic> results = await apiService.searchMovies(query);
      _movies = results.map((json) => Movie.fromJson(json)).toList();
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  // Reset la recherche en refaisant appel à fetchMovies
  Future<void> resetMovies() async {
    isSearching = false;
    await fetchMovies();
  }

  // ------------------ DETAIL FILM ------------------
  bool isDetailLoading = false;
  String? detailError;

  Future<void> fetchMovieDetails(Movie movie) async {
    // si déjà chargé, on ne refait pas l'appel
    if (movie.runtime != null || movie.genres != null) {
      return;
    }

    isDetailLoading = true;
    detailError = null;
    notifyListeners();

    try {
      final data = await apiService.fetchMovieDetails(movie.id);

      // Met à jour les champs manquants
      movie.runtime = data['runtime'];
      movie.genres = data['genres'] != null
          ? List<String>.from(data['genres'].map((g) => g['name']))
          : null;
    } catch (e) {
      detailError = e.toString();
    }

    isDetailLoading = false;
    notifyListeners();
  }
}
