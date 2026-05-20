class ShowModel {
  final int id;
  final String name;
  final String imageUrl;
  final String originalImageUrl;
  final double rating;
  final List<String> genres;
  final String summary;

  ShowModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.originalImageUrl,
    required this.rating,
    required this.genres,
    required this.summary,
  });

  factory ShowModel.fromJson(Map<String, dynamic> json) {
    return ShowModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      imageUrl: json['image'] != null ? json['image']['medium'] ?? '' : '',
      originalImageUrl: json['image'] != null ? json['image']['original'] ?? '' : '',
      rating: (json['rating'] != null && json['rating']['average'] != null)
          ? (json['rating']['average'] as num).toDouble()
          : 0.0,
      genres: json['genres'] != null ? List<String>.from(json['genres']) : [],
      summary: json['summary'] ?? 'No overview available.',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': {
        'medium': imageUrl,
        'original': originalImageUrl,
      },
      'rating': {
        'average': rating,
      },
      'genres': genres,
      'summary': summary,
    };
  }
}