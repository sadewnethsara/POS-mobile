import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_app/data/models/product.dart';
import 'package:mobile_app/features/cart/domain/cart_model.dart';

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier();
});

class CartNotifier extends StateNotifier<CartState> {
  CartNotifier() : super(CartState());

  void addItem(Product product) {
    final existingIndex = state.items.indexWhere(
      (item) => item.product.barcode == product.barcode,
    );

    if (existingIndex >= 0) {
      final updatedItems = [...state.items];
      final existingItem = updatedItems[existingIndex];
      updatedItems[existingIndex] = existingItem.copyWith(
        quantity: existingItem.quantity + 1,
      );
      state = state.copyWith(items: updatedItems);
    } else {
      state = state.copyWith(
        items: [
          ...state.items,
          CartItem(product: product, quantity: 1),
        ],
      );
    }
  }

  void removeItem(Product product) {
    state = state.copyWith(
      items: state.items
          .where((item) => item.product.barcode != product.barcode)
          .toList(),
    );
  }

  void updateQuantity(Product product, int quantity) {
    if (quantity <= 0) {
      removeItem(product);
      return;
    }

    final index = state.items.indexWhere(
      (item) => item.product.barcode == product.barcode,
    );
    if (index >= 0) {
      final updatedItems = [...state.items];
      updatedItems[index] = updatedItems[index].copyWith(quantity: quantity);
      state = state.copyWith(items: updatedItems);
    }
  }

  void clearCart() {
    state = CartState();
  }

  void applyPercentageDiscount(double percentage) {
    state = state.copyWith(discountPercentage: percentage, discountAmount: 0);
  }

  void applyFixedDiscount(double amount) {
    state = state.copyWith(discountAmount: amount, discountPercentage: 0);
  }
}
