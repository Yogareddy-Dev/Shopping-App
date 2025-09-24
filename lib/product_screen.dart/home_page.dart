import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoopingapp/providers.dart';
import 'package:shoopingapp/widgets/category_widget.dart';
import 'package:shoopingapp/widgets/custom_textfield.dart';
import 'package:shoopingapp/widgets/product_card.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void onSearch() {
    ref
        .read(productViewmodelProvider.notifier)
        .searchProducts(searchController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "PickKart",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                          shadows: [
                            Shadow(color: Colors.black, offset: Offset(-3, 2)),
                          ],
                          color: Color.fromARGB(255, 6, 72, 186),
                        ),
                      ),
                      Text(
                        "pick & buy instantly",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.person_rounded, size: 30),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                height: 40,
                child: Row(
                  children: [
                    Expanded(
                      child: CustomTextfield(
                        hintText: "Search products...",
                        controller: searchController,
                      ),
                    ),
                    const SizedBox(width: 12),
                    FloatingActionButton(
                      mini: true,
                      backgroundColor: const Color.fromARGB(255, 242, 37, 1),
                      onPressed: onSearch,
                      child: const Icon(Icons.search, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),
            const CategoryWidget(),
            const SizedBox(height: 10),

            const Expanded(child: ProductCard()),
          ],
        ),
      ),
    );
  }
}
