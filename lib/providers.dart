import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'package:shoopingapp/cart/cart_viewmodel.dart';
import 'package:shoopingapp/product_screen.dart/product_model.dart';

import 'package:shoopingapp/product_screen.dart/product_service.dart';
import 'package:shoopingapp/product_screen.dart/product_viewmodel.dart';
import 'package:shoopingapp/whishlist/whishlist_viewmodel.dart';

final productServiceProvider = Provider((ref) => ProductService());
final productViewmodelProvider =
    StateNotifierProvider<ProductViewModel, ProductState>((ref) {
      final productService = ref.read(productServiceProvider);
      return ProductViewModel(productService);
    });

final cartProvider = StateNotifierProvider<CartViewmodel, List<CartItem>>(
  (ref) => CartViewmodel(),
);

final wishlistProvider =
    StateNotifierProvider<WhishlistViewmodel, List<ProductModel>>(
      (ref) => WhishlistViewmodel(),
    );
