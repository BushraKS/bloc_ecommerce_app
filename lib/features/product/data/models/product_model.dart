class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final double? rating;
  final String thumbnail;
  final String category;
  final List<dynamic>? images;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    this.rating,
    required this.thumbnail,
    required this.category,
    this.images,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'],
        title: json['title'],
        description: json['description'] ?? '',
        price: (json['price'] as num).toDouble(),
        rating: json['rating'] != null ? (json['rating'] as num).toDouble() : null,
        thumbnail: json['thumbnail'] ?? '',
        category: json['category'] ?? '',
        images: json['images'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'price': price,
        'rating': rating,
        'thumbnail': thumbnail,
        'category': category,
        'images': images,
      };
}
