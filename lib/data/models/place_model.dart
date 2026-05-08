class PlaceModel {
  final int id;
  final String title;
  final String url;
  final String location; // Naya field add kiya hai
  bool isFavorite;

  PlaceModel({
    required this.id,
    required this.title,
    required this.url,
    required this.location, // Constructor mein add kiya
    this.isFavorite = false,
  });

  factory PlaceModel.fromJson(Map<String, dynamic> json) {
    return PlaceModel(
      id: json['id'],
      title: json['title'],
      url: json['url'],
      location: json['location'] ?? 'New Zealand', // Default value agar purana data ho
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'url': url,
      'location': location,
      'isFavorite': isFavorite,
    };
  }
}