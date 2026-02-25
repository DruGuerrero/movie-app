import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../repositories/movie_repository.dart';
import '../services/tmdb_service.dart';

class MovieProvider extends ChangeNotifier {
  final MovieRepository _repository = MovieRepository(TMDBService());

  List<Movie> _movies = [];
  Movie? _selectedMovie;
  bool _isLoading = false;
  String? _error;
  int _currentPage = 1;
  int _totalPages = 1;
  String _lastQuery = '';

  // Getters
  List<Movie> get movies => _movies;
  Movie? get selectedMovie => _selectedMovie;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get currentPage => _currentPage;
  int get totalPages => _totalPages;

  Future<void> searchMovies(String query, {int page = 1}) async {
    if (query.isEmpty) {
      _movies = [];
      _error = null;
      notifyListeners();
      return;
    }

    _isLoading = true;
    _error = null;
    _lastQuery = query;
    notifyListeners();

    try {
      final result = await _repository.searchMovies(
        query: query,
        page: page,
      );

      _movies = result.movies;
      _currentPage = result.currentPage;
      _totalPages = result.totalPages;
    } catch (e) {
      _error = e.toString();
      _movies = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getMovieDetails(int movieId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _selectedMovie = await _repository.getMovieDetails(movieId);
    } catch (e) {
      _error = e.toString();
      _selectedMovie = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearSelection() {
    _selectedMovie = null;
    notifyListeners();
  }

  Future<void> loadNextPage() async {
    if (_currentPage < _totalPages && _lastQuery.isNotEmpty) {
      await searchMovies(_lastQuery, page: _currentPage + 1);
    }
  }
}
