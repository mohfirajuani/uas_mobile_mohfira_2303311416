class Movie {
  final int id;
  final String title;
  final String image;
  final String imdbId;

  Movie({
    required this.id,
    required this.title,
    required this.image,
    required this.imdbId,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json["id"] ?? 0,
      title: json["title"] ?? "No Title",
      image: json["posterURL"] ?? "",
      imdbId: json["imdbId"] ?? "",
    );
  }
}