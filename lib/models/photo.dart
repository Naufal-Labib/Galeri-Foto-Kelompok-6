class Photo {
  final int id;
  final String title;
  final String? description;
  final String imageUrl;  // untuk ditampilkan
  final String imagePath; // untuk dihapus
  final DateTime createdAt;

  Photo({
    required this.id,
    required this.title,
    this.description,
    required this.imageUrl,
    required this.imagePath,
    required this.createdAt,
  });
}