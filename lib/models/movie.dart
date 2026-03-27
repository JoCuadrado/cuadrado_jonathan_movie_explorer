import 'package:json_annotation/json_annotation.dart';

part 'movie.g.dart';

@JsonSerializable()
class Movie {
  final int id;
  final String title;
  final String overview;
  final bool adult;

  @JsonKey(name: 'poster_path')
  final String? posterPath;

  @JsonKey(name: 'backdrop_path')
  final String? backdropPath;

  @JsonKey(name: 'release_date')
  final String? releaseDate;

  @JsonKey(name: 'original_language')
  final String originalLanguage;

  // Champs détails (mutables)
  int? runtime;
  List<String>? genres;

  Movie({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    this.releaseDate,
    required this.adult,
    required this.originalLanguage,
    this.runtime,
    this.genres,
  });

  factory Movie.fromJson(Map<String, dynamic> json) => _$MovieFromJson(json);

  Map<String, dynamic> toJson() => _$MovieToJson(this);

  String get releaseYear {
    if (releaseDate == null || releaseDate!.isEmpty) {
      return '';
    }
    return releaseDate!.split('-')[0];
  }

  String get formattedRuntime {
    if (runtime == null) return '';

    final hours = runtime! ~/ 60;
    final minutes = runtime! % 60;

    if (hours == 0) {
      return '$minutes min';
    }

    return '${hours}h ${minutes}min';
  }
}
