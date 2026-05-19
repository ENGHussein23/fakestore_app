class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  int quantity;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    this.quantity = 0,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      category: json['category'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'description': description,
    'price': price,
    'category': category,
    'image': image,
    'quantity': quantity,
  };

  factory ProductModel.fromMap(Map<String, dynamic> map) => ProductModel(
    id: map['id'],
    title: map['title'],
    description: map['description'],
    price: map['price'] is int ? (map['price'] as int).toDouble() : map['price'],
    category: map['category'],
    image: map['image'],
    quantity: map['quantity'] ?? 0,
  );

  ProductModel copyWith({int? quantity}) {
    return ProductModel(
      id: id,
      title: title,
      description: description,
      price: price,
      category: category,
      image: image,
      quantity: quantity ?? this.quantity,
    );
  }
}
