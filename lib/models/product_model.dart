class Product {
  int? id;
  String name;
  String category;
  double price;
  String description;
  String status;
  String? imagePath;

  Product({
    this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.status,
    this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'description': description,
      'status': status,
      'imagePath': imagePath,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      category: map['category'],
      price: map['price'],
      description: map['description'],
      status: map['status'],
      imagePath: map['imagePath'],
    );
  }
}
