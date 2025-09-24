import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoopingapp/product_screen.dart/product_page.dart';
import 'package:shoopingapp/providers.dart';

class WhishlistScreen extends ConsumerWidget {
  const WhishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref.watch(wishlistProvider);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Favourites',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        itemCount: item.length,
        itemBuilder: (context, index) {
          final cartItem = item[index];
          final isfavourite = ref
              .watch(wishlistProvider.notifier)
              .isFavourite(cartItem);
          return Padding(
            padding: const EdgeInsets.all(3.0),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductPage(productId: cartItem.id),
                  ),
                );
              },
              child: ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                tileColor: const Color.fromARGB(255, 255, 249, 196),
                title: Text(cartItem.title),
                subtitle: Text(
                  cartItem.price.toString(),
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: IconButton(
                  onPressed: () {
                    ref
                        .read(wishlistProvider.notifier)
                        .toggleFavourite(cartItem);
                  },
                  icon: isfavourite
                      ? const Icon(Icons.favorite)
                      : const Icon(Icons.favorite_border),
                  color: Colors.red,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
