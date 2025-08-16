class RepairOrder {
  int? id;
  String customerName;
  String contact;
  int productId;
  String problemDescription;
  String assignedTechnician;
  String estimatedDelivery;
  String status;

  RepairOrder({
    this.id,
    required this.customerName,
    required this.contact,
    required this.productId,
    required this.problemDescription,
    required this.assignedTechnician,
    required this.estimatedDelivery,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customerName': customerName,
      'contact': contact,
      'productId': productId,
      'problemDescription': problemDescription,
      'assignedTechnician': assignedTechnician,
      'estimatedDelivery': estimatedDelivery,
      'status': status,
    };
  }

  factory RepairOrder.fromMap(Map<String, dynamic> map) {
    return RepairOrder(
      id: map['id'],
      customerName: map['customerName'],
      contact: map['contact'],
      productId: map['productId'],
      problemDescription: map['problemDescription'],
      assignedTechnician: map['assignedTechnician'],
      estimatedDelivery: map['estimatedDelivery'],
      status: map['status'],
    );
  }
}
