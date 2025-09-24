import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoopingapp/product_screen.dart/product_page.dart';
import 'package:shoopingapp/providers.dart';

class ProductCard extends ConsumerWidget {
  const ProductCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Consumer(
      builder: (context, ref, child) {
        final state = ref.watch(productViewmodelProvider);
        return state.isLoading
            ? const Center(child: CircularProgressIndicator())
            : state.error != null
            ? Center(child: Text(state.error.toString()))
            : GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: state.products?.length,
                itemBuilder: (context, index) {
                  final product = state.products![index];
                  final isFav = ref
                      .watch(wishlistProvider)
                      .any((p) => p.id == product.id);

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ProductPage(productId: product.id),
                        ),
                      );
                    },
                    child: Card(
                      color: const Color.fromARGB(255, 255, 249, 196),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 100,
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: Image.network(product.thumbnail),
                                  ),
                                  Positioned(
                                    top: 12,
                                    left: -40,
                                    child: Transform.rotate(
                                      angle: -0.7,
                                      child:
                                          product.discountPercentage
                                                  .floor()
                                                  .toString() !=
                                              0.toString()
                                          ? Container(
                                              height: 25,
                                              width: 120,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 4,
                                                  ),
                                              color: const Color.fromARGB(
                                                255,
                                                242,
                                                37,
                                                1,
                                              ),
                                              alignment: Alignment.center,
                                              child: Text(
                                                "${product.discountPercentage.floor().toString()}%OFF",
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            )
                                          : null,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              product.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color.fromARGB(255, 5, 136, 243),
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 1),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        product.rating.toString(),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(width: 3),
                                      const Icon(
                                        Icons.star,
                                        size: 14,
                                        color: Color.fromARGB(
                                          255,
                                          228,
                                          209,
                                          34,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    ref
                                        .read(wishlistProvider.notifier)
                                        .toggleFavourite(product);
                                  },
                                  icon: Icon(
                                    isFav
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isFav ? Colors.red : Colors.grey,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 1),

                            Text(
                              "₹${product.price}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color.fromARGB(255, 201, 63, 21),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
      },
    );
  }
}
