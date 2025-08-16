import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/order_controller.dart';
import '../models/order_model.dart';

class OrdersPage extends StatelessWidget {
  final OrderController controller = Get.put(OrderController());

  OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchOrders();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Repair Orders"),
      ),
      body: Obx(() {
        if (controller.orders.isEmpty) {
          return const Center(
            child: Text("No orders added",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(10),
          itemCount: controller.orders.length,
          itemBuilder: (_, index) {
            final order = controller.orders[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              color: const Color.fromARGB(255, 255, 255, 255),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                title: Text(
                  order.customerName,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.blue.shade800),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 5),
                    Text("Problem: ${order.problemDescription}",
                        style: const TextStyle(color: Colors.black87)),
                    Text("Status: ${order.status}",
                        style: TextStyle(
                            color: order.status == "Completed"
                                ? Colors.green
                                : Colors.orange)),
                    const SizedBox(height: 5),
                    Text("Technician: ${order.assignedTechnician}",
                        style:
                            TextStyle(fontSize: 12, color: Colors.grey[700])),
                    Text("Delivery: ${order.estimatedDelivery}",
                        style:
                            TextStyle(fontSize: 12, color: Colors.grey[700])),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _showForm(context, order: order),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => controller.deleteOrder(order.id!),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () => _showForm(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _showForm(BuildContext context, {RepairOrder? order}) {
    final formKey = GlobalKey<FormState>();

    final nameCtrl = TextEditingController(text: order?.customerName ?? "");
    final contactCtrl = TextEditingController(text: order?.contact ?? "");
    final productIdCtrl =
        TextEditingController(text: order?.productId.toString() ?? "");
    final problemCtrl =
        TextEditingController(text: order?.problemDescription ?? "");
    final techCtrl =
        TextEditingController(text: order?.assignedTechnician ?? "");
    final deliveryCtrl =
        TextEditingController(text: order?.estimatedDelivery ?? "");
    final statusCtrl = TextEditingController(text: order?.status ?? "");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(order == null ? "Add Order" : "Edit Order"),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: "Customer Name"),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? "Customer name is required"
                      : null,
                ),
                TextFormField(
                  controller: contactCtrl,
                  decoration: const InputDecoration(labelText: "Contact"),
                  keyboardType: TextInputType.phone,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return "Contact number is required";
                    }
                    if (!RegExp(r'^[0-9]{10}$').hasMatch(v.trim())) {
                      return "Enter valid 10-digit number";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: productIdCtrl,
                  decoration: const InputDecoration(labelText: "Product ID"),
                  keyboardType: TextInputType.number,
                  validator: (v) => v == null || v.trim().isEmpty
                      ? "Product ID is required"
                      : null,
                ),
                TextFormField(
                  controller: problemCtrl,
                  decoration: const InputDecoration(labelText: "Problem Description"),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? "Problem description is required"
                      : null,
                ),
                TextFormField(
                  controller: techCtrl,
                  decoration: const InputDecoration(labelText: "Technician"),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? "Technician name is required"
                      : null,
                ),
                TextFormField(
                  controller: deliveryCtrl,
                  decoration: const InputDecoration(labelText: "Estimated Delivery"),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? "Delivery date is required"
                      : null,
                ),
          DropdownButtonFormField<String>(
  value: statusCtrl.text.isNotEmpty ? statusCtrl.text : "Pending",
  decoration: const InputDecoration(labelText: "Status"),
  items: ["Pending", "In Progress", "Completed", "Delivered"]
      .map((status) => DropdownMenuItem(
            value: status,
            child: Text(status),
          ))
      .toList(),
  onChanged: (val) {
    statusCtrl.text = val!;
  },
),

              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            onPressed: () {
              if (formKey.currentState!.validate()) {
                final newOrder = RepairOrder(
                  id: order?.id,
                  customerName: nameCtrl.text.trim(),
                  contact: contactCtrl.text.trim(),
                  productId: int.tryParse(productIdCtrl.text.trim()) ?? 0,
                  problemDescription: problemCtrl.text.trim(),
                  assignedTechnician: techCtrl.text.trim(),
                  estimatedDelivery: deliveryCtrl.text.trim(),
                  status: statusCtrl.text.trim(),
                );
                if (order == null) {
                  controller.addOrder(newOrder);
                } else {
                  controller.updateOrder(newOrder);
                }
                Navigator.pop(context);
              }
            },
            child: const Text("Save",style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
