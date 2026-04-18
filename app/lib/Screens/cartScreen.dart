import 'package:app/Controllers/cartController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Cartscreen extends StatelessWidget {
  Cartscreen({super.key});

  final cartcontroller = Get.find<Cartcontroller>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cart"),
        centerTitle: true,
      ),
      body: Obx(() {
        // 🛒 Empty Cart
        if (cartcontroller.cart.isEmpty) {
          return const Center(
            child: Text(
              "Your cart is empty 🛒",
              style: TextStyle(fontSize: 18),
            ),
          );
        }

        final items = cartcontroller.cart.entries.toList();

        return Column(
          children: [
            /// 🧾 ITEM LIST
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];

                  return ListTile(
                    title: Text(item.key),
                    subtitle: Text("Quantity: ${item.value}"),
                    trailing: IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: () {
                        cartcontroller.removeItem(item.key, 0);
                      },
                    ),
                  );
                },
              ),
            ),

            /// 💰 TOTAL
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                "Total: ₹${cartcontroller.total()}",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            /// 🧾 PLACE ORDER BUTTON
            Padding(
              padding: const EdgeInsets.all(10),
              child: ElevatedButton(
                onPressed: () {
                  if (cartcontroller.cart.isEmpty) {
                    Get.snackbar(
                      "Cart is empty",
                      "Please add items before placing order",
                      backgroundColor: Colors.orange,
                      colorText: Colors.white,
                    );
                    return;
                  }

                 Get.dialog(
  AlertDialog(
    title: const Text("Confirm Order"),
    content: const Text("Do you want to place this order?"),
    actions: [
      /// ❌ CANCEL
      TextButton(
        onPressed: () {
          Get.back(); // dialog close
        },
        child: const Text("Cancel"),
      ),

      /// ✅ CONFIRM
      TextButton(
        onPressed: () {
          Get.back(); // first dialog close

          // second success dialog
          Get.dialog(
            AlertDialog(
              title: const Text("Order Placed 🎉"),
              content: const Text(
                  "Your order has been placed successfully."),
              actions: [
                TextButton(
                  onPressed: () {
                    cartcontroller.clearCart();
                    Get.back();
                  },
                  child: const Text("OK"),
                  
                ),
              ],
            ),
          );
        },
        child: const Text("Confirm"),
      ),
    ],
  ),
);
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.green,
                ),
                child: const Text(
                  "Place Order",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}