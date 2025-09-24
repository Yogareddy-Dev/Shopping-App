import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:shoopingapp/cart/cart_page.dart';
import 'package:shoopingapp/product_screen.dart/home_page.dart';
import 'package:shoopingapp/whishlist/whishlist_screen.dart';

class BattomNavigator extends StatefulWidget {
  const BattomNavigator({super.key});

  @override
  State<BattomNavigator> createState() => _BattomNavigatorState();
}

class _BattomNavigatorState extends State<BattomNavigator> {
  int _currentIndex = 0;
  final List<Widget> _pages = [
    const HomePage(),
    const WhishlistScreen(),
    const CartPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        index: 0,
        color: Colors.green,
        buttonBackgroundColor: const Color.fromARGB(255, 242, 37, 1),
        backgroundColor: const Color.fromARGB(255, 255, 249, 196),
        height: 50,
        items: const [
          Icon(Icons.home, color: Colors.white),
          Icon(Icons.favorite, color: Colors.white),

          Icon(Icons.shopping_cart, color: Colors.white),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
