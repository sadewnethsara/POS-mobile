import 'package:mobile_app/data/models/product.dart';

class CartItem {
  final Product product;
  final int quantity;

  CartItem({required this.product, required this.quantity});

  double get total => product.price * quantity;

  CartItem copyWith({Product? product, int? quantity}) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }
}

class CartState {
  final List<CartItem> items;
  final double discountAmount;
  final double discountPercentage;

  CartState({
    this.items = const [],
    this.discountAmount = 0,
    this.discountPercentage = 0,
  });

  double get subtotal => items.fold(0, (sum, item) => sum + item.total);

  double get total {
    double total = subtotal;
    if (discountPercentage > 0) {
      total -= total * (discountPercentage / 100);
    }
    total -= discountAmount;
    return total < 0 ? 0 : total;
  }

  CartState copyWith({
    List<CartItem>? items,
    double? discountAmount,
    double? discountPercentage,
  }) {
    return CartState(
      items: items ?? this.items,
      discountAmount: discountAmount ?? this.discountAmount,
      discountPercentage: discountPercentage ?? this.discountPercentage,
    );
  }
}
