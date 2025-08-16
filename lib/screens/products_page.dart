import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../models/product_model.dart';

class ProductsPage extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());

  ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchProducts();
    return Scaffold(
      appBar: AppBar(title: const Text("Products")),
      body: Obx(() {
        if (controller.products.isEmpty) {
          return const Center(child: Text("No products added"));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.products.length,
          itemBuilder: (_, index) {
            final product = controller.products[index];
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 224, 241, 255),
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(2, 2),
                  )
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: CircleAvatar(
                  backgroundColor: Colors.blue.shade200,
                  radius: 28,
                  backgroundImage: product.imagePath != null
                      ? AssetImage(product.imagePath!)
                      : null,
                  child: product.imagePath == null
                      ? const Icon(Icons.shop, size: 28, color: Colors.white)
                      : null,
                ),
                title: Text(
                  product.name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(
                      "${product.category} | ₹${product.price}",
                      style: const TextStyle(color: Colors.black87),
                    ),
                    if (product.status.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Chip(
                          label: Text(product.status,
                              style:
                                  const TextStyle(fontSize: 12, color: Colors.white)),
                          backgroundColor: product.status == "Available"
                              ? Colors.green
                              : Colors.red.shade300,
                        ),
                      ),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _showForm(context, product: product),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => controller.deleteProduct(product.id!),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showForm(context),
        backgroundColor: Colors.blue,
        icon: const Icon(Icons.add,color: Colors.white,),
        label: const Text("Add Product",style: TextStyle(color: Colors.white),),
      ),
    );
  }

void _showForm(BuildContext context, {Product? product}) {
  final formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController(text: product?.name ?? "");
  final categoryCtrl = TextEditingController(text: product?.category ?? "");
  final priceCtrl =
      TextEditingController(text: product?.price.toString() ?? "");
  final descCtrl = TextEditingController(text: product?.description ?? "");
  final statusCtrl = TextEditingController(text: product?.status ?? "");

  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(product == null ? "Add Product" : "Edit Product"),
      content: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: "Name"),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? "Name is required" : null,
              ),
              TextFormField(
                controller: categoryCtrl,
                decoration: const InputDecoration(labelText: "Category"),
                validator: (v) => v == null || v.trim().isEmpty
                    ? "Category is required"
                    : null,
              ),
              TextFormField(
                controller: priceCtrl,
                decoration: const InputDecoration(labelText: "Price"),
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return "Price is required";
                  if (double.tryParse(v) == null) return "Enter valid number";
                  return null;
                },
              ),
              TextFormField(
                controller: descCtrl,
                decoration: const InputDecoration(labelText: "Description"),
                validator: (v) => v == null || v.trim().isEmpty
                    ? "Description is required"
                    : null,
              ),
          DropdownButtonFormField<String>(
  value: statusCtrl.text.isNotEmpty ? statusCtrl.text : "Available", // default
  decoration: const InputDecoration(labelText: "Status"),
  items: ["Available", "Out of Stock", "Pending", "Completed"]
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
              final newProduct = Product(
                id: product?.id,
                name: nameCtrl.text.trim(),
                category: categoryCtrl.text.trim(),
                price: double.tryParse(priceCtrl.text.trim()) ?? 0.0,
                description: descCtrl.text.trim(),
                status: statusCtrl.text.trim(),
              );
              if (product == null) {
                controller.addProduct(newProduct);
              } else {
                controller.updateProduct(newProduct);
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
