class ProductModel {
  final int id;
  final String name;
  final String category;
  final String description;
  final double price;
  final double rating;
  final int stock;
  final String image;
  final bool isFavorite;
  final bool isPopular;

  ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.rating,
    required this.stock,
    required this.image,
    this.isFavorite = false,
    this.isPopular = false,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      stock: json['stock'],
      image: json['image'],
      isFavorite: json['isFavorite'] ?? false,
      isPopular: json['isPopular'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "category": category,
      "description": description,
      "price": price,
      "rating": rating,
      "stock": stock,
      "image": image,
      "isFavorite": isFavorite,
      "isPopular": isPopular,
    };
  }

  ProductModel copyWith({
    int? id,
    String? name,
    String? category,
    String? description,
    double? price,
    double? rating,
    int? stock,
    String? image,
    bool? isFavorite,
    bool? isPopular,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      stock: stock ?? this.stock,
      image: image ?? this.image,
      isFavorite: isFavorite ?? this.isFavorite,
      isPopular: isPopular ?? this.isPopular,
    );
  }
}
