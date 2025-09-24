import 'package:flutter_riverpod/legacy.dart';
import 'package:shoopingapp/product_screen.dart/product_model.dart';
import 'package:shoopingapp/product_screen.dart/product_service.dart';

class ProductState {
  final bool isLoading;
  final List<ProductModel>? products;
  final String? error;

  ProductState({this.isLoading = false, this.products, this.error});

  ProductState copyWith({
    bool? isLoading,
    List<ProductModel>? products,
    String? error,
  }) {
    return ProductState(
      isLoading: isLoading ?? this.isLoading,
      products: products ?? this.products,
      error: error ?? this.error,
    );
  }
}

class ProductViewModel extends StateNotifier<ProductState> {
  final ProductService _productService;

  ProductViewModel(this._productService)
    : super(ProductState(isLoading: true, products: [], error: null)) {
    fetchProducts('all');
  }

  Future<void> fetchProducts(String category) async {
    try {
      state = state.copyWith(isLoading: true);

      final products = await _productService.fetchProducts(category);

      state = state.copyWith(isLoading: false, products: products);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> searchProducts(String query) async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      final products = await _productService.searchProducts(query);
      state = state.copyWith(products: products, isLoading: false, error: null);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }
}
