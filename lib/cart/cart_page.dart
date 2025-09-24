import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoopingapp/checkout/checkout_page.dart';
import 'package:shoopingapp/providers.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final totalPrice = ref.watch(cartProvider.notifier).totalCost;
    final totalQuantity = ref.watch(cartProvider.notifier).totalItems;

    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final item = cart[index];

                return Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: ListTile(
                    tileColor: Colors.amber[100],
                    leading: CircleAvatar(
                      foregroundImage: NetworkImage(item.product.thumbnail),
                    ),
                    title: Text(item.product.title),
                    subtitle: Text(
                      "₹${(item.product.price * item.quantity).toStringAsFixed(2)}",
                    ),
                    trailing: SizedBox(
                      width: 150,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () {
                              ref
                                  .read(cartProvider.notifier)
                                  .decreaseQuantity(item.product.id);
                            },
                          ),

                          Text(item.quantity.toString()),

                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {
                              ref
                                  .read(cartProvider.notifier)
                                  .increaseQuantity(item.product.id);
                            },
                          ),

                          IconButton(
                            icon: const Icon(
                              Icons.delete_forever_outlined,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              ref
                                  .read(cartProvider.notifier)
                                  .deleteProduct(item.product);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.grey[200],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Total Items: $totalQuantity"),
                    const SizedBox(height: 12),
                    Text(
                      "Total Price: ₹${totalPrice.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: () {
                    if (totalQuantity == 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Your Cart is Empty")),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              PaymentPage(totalAmount: totalPrice),
                        ),
                      );
                    }
                  },
                  child: const Text("Order Now"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
