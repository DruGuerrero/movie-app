class Movie {
  final int id;
  final String title;
  final String? director;
  final DateTime? releaseDate;
  final String? description;
  final List<String> genres;
  final double rating;
  final String? posterPath;

  Movie({
    required this.id,
    required this.title,
    this.director,
    this.releaseDate,
    this.description,
    this.genres = const [],
    this.rating = 0.0,
    this.posterPath,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? json['name'] ?? 'Unknown',
      releaseDate: json['release_date'] != null
          ? DateTime.tryParse(json['release_date'])
          : null,
      description: json['overview'],
      genres: _parseGenres(json['genres']),
      rating: (json['vote_average'] ?? 0.0).toDouble(),
      posterPath: json['poster_path'],
    );
  }

  static List<String> _parseGenres(dynamic genres) {
    if (genres == null) return [];
    if (genres is List) {
      return genres
          .map((g) => g is Map ? g['name']?.toString() ?? '' : g.toString())
          .where((g) => g.isNotEmpty)
          .toList();
    }
    return [];
  }
}
