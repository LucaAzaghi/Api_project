class Anime {
  final int malId;
  final String title;
  final String imageUrl;

  Anime({
    required this.malId,
    required this.title,
    required this.imageUrl,
  });
  
  factory Anime.fromJson(Map<String, dynamic> json) {
    return Anime(
      malId: json['mal_id'] ?? 0,
      title: json['title'] ?? 'Titolo non disponibile',
      imageUrl: json['images']?['jpg']?['image_url'] ?? '',
    );
  }
}