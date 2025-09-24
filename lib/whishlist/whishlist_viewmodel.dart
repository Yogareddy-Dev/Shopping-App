import 'package:flutter_riverpod/legacy.dart';
import 'package:shoopingapp/product_screen.dart/product_model.dart';

class WhishlistViewmodel extends StateNotifier<List<ProductModel>> {
  WhishlistViewmodel() : super([]);

  void addFavourite(ProductModel product) {
    final exist = state.any((p) => p.id == product.id);
    if (!exist) {
      state = [...state, product];
    }
  }

  void removeFavourite(ProductModel product) {
    state = state.where((p) => p.id != product.id).toList();
  }

  bool isFavourite(ProductModel product) {
    return state.any((p) => p.id == product.id);
  }

  void toggleFavourite(ProductModel product) {
    if (isFavourite(product)) {
      removeFavourite(product);
    } else {
      addFavourite(product);
    }
  }

  void clearwishlist() {
    state = [];
  }
}
