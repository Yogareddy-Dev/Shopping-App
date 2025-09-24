import 'package:flutter_riverpod/legacy.dart';
import 'package:shoopingapp/product_screen.dart/product_model.dart';

class CartItem {
  final ProductModel product;
  final int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice => quantity * product.price;
}

class CartViewmodel extends StateNotifier<List<CartItem>> {
  CartViewmodel() : super([]);

  void addProduct(ProductModel product) {
    final exist = state.any((p) => p.product.id == product.id);
    if (!exist) {
      state = [...state, CartItem(product: product)];
    }
  }

  void deleteProduct(ProductModel product) {
    state = state.where((p) => p.product.id != product.id).toList();
  }

  void increaseQuantity(int id) {
    state = state.map((item) {
      if (item.product.id == id) {
        return CartItem(product: item.product, quantity: item.quantity + 1);
      } else {
        return item;
      }
    }).toList();
  }

  void decreaseQuantity(int id) {
    state = state
        .map((item) {
          if (item.product.id == id) {
            final newQty = item.quantity - 1;
            return newQty > 0
                ? CartItem(product: item.product, quantity: newQty)
                : null;
          } else {
            return item;
          }
        })
        .whereType<CartItem>()
        .toList();
  }

  double get totalCost => state.fold(0, (sum, item) => sum + item.totalPrice);
  int get totalItems => state.fold(0, (sum, item) => sum + item.quantity);
}
