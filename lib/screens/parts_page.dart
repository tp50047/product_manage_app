import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/part_controller.dart';
import '../models/part_model.dart';

class PartsPage extends StatelessWidget {
  final PartController controller = Get.put(PartController());

  PartsPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchParts();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Parts Management"),
      ),
      body: Obx(() {
        if (controller.parts.isEmpty) {
          return const Center(
            child: Text(
              "No parts added",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.parts.length,
          itemBuilder: (_, index) {
            final part = controller.parts[index];
            return Card(
              elevation: 5,
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              color: Colors.deepPurple.shade50,
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                title: Text(
                  part.partName,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  "Qty: ${part.quantity} | Status: ${part.status}",
                  style: const TextStyle(color: Colors.black54),
                ),
                leading: const CircleAvatar(
                  backgroundColor: Colors.deepPurple,
                  child: Icon(Icons.build, color: Colors.white),
                ),
                trailing: Wrap(
                  spacing: 10,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _showForm(context, part: part),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => controller.deletePart(part.id!),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: () => _showForm(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _showForm(BuildContext context, {Part? part}) {
    final formKey = GlobalKey<FormState>();

    final nameCtrl = TextEditingController(text: part?.partName ?? "");
    final productIdCtrl =
        TextEditingController(text: part?.productId.toString() ?? "");
    final qtyCtrl =
        TextEditingController(text: part?.quantity.toString() ?? "");
    final statusCtrl = TextEditingController(text: part?.status ?? "");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(part == null ? "Add Part" : "Edit Part"),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildTextFormField(nameCtrl, "Part Name", Icons.memory,
                    validator: (v) => v == null || v.trim().isEmpty
                        ? "Part Name is required"
                        : null),
                _buildTextFormField(productIdCtrl, "Product ID", Icons.qr_code,
                    isNumber: true,
                    validator: (v) => v == null || v.trim().isEmpty
                        ? "Product ID required"
                        : null),
                _buildTextFormField(
                    qtyCtrl, "Quantity", Icons.format_list_numbered,
                    isNumber: true, validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return "Quantity required";
                  }
                  if (int.tryParse(v) == null) {
                    return "Enter a valid number";
                  }
                  return null;
                }),
            DropdownButtonFormField<String>(
  value: statusCtrl.text.isNotEmpty ? statusCtrl.text : "Available",
  decoration: InputDecoration(
    labelText: "Status",
    prefixIcon: const Icon(Icons.assignment_turned_in, color: Colors.deepPurple),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    filled: true,
    fillColor: Colors.deepPurple.shade50,
  ),
  items: ["Available", "Low Stock", "Out of Stock"]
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
            child: const Text("Cancel", style: TextStyle(color: Colors.red)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
            onPressed: () {
              if (formKey.currentState!.validate()) {
                final newPart = Part(
                  id: part?.id,
                  partName: nameCtrl.text.trim(),
                  productId: int.tryParse(productIdCtrl.text.trim()) ?? 0,
                  quantity: int.tryParse(qtyCtrl.text.trim()) ?? 0,
                  status: statusCtrl.text.trim(),
                );
                if (part == null) {
                  controller.addPart(newPart);
                } else {
                  controller.updatePart(newPart);
                }
                Navigator.pop(context);
              }
            },
            child: const Text("Save",style: TextStyle(color: Colors.white),),
          ),
        ],
      ),
    );
  }

  Widget _buildTextFormField(
      TextEditingController ctrl, String label, IconData icon,
      {bool isNumber = false, String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: ctrl,
        validator: validator,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.deepPurple),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.deepPurple.shade50,
        ),
      ),
    );
  }
}
