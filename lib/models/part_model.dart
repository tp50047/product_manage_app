class Part {
  int? id;
  String partName;
  int productId;
  int quantity;
  String status;

  Part({
    this.id,
    required this.partName,
    required this.productId,
    required this.quantity,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'partName': partName,
      'productId': productId,
      'quantity': quantity,
      'status': status,
    };
  }

  factory Part.fromMap(Map<String, dynamic> map) {
    return Part(
      id: map['id'],
      partName: map['partName'],
      productId: map['productId'],
      quantity: map['quantity'],
      status: map['status'],
    );
  }
}
