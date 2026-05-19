import 'package:equatable/equatable.dart';
import 'package:fakestore_app/features/products/data/models/product_model.dart';

class CartItem extends Equatable {
  final ProductModel product;
  final int quantity;

  const CartItem({
    required this.product,
    required this.quantity,
  });

  CartItem copyWith({
    ProductModel? product,
    int? quantity,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'product': product.toMap(),
      'quantity': quantity,
    };
  }

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      product: ProductModel.fromMap(Map<String, dynamic>.from(map['product'])),
      quantity: map['quantity'],
    );
  }

  @override
  List<Object?> get props => [product, quantity];
}

// STATES
abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartUpdated extends CartState {
  final List<CartItem> items;

  const CartUpdated({required this.items});

  // إضافة getter لحساب المجموع الكلي
  double get total {
    return items.fold(
        0, (previousValue, element) => previousValue + element.product.price * element.quantity);
  }

  @override
  List<Object?> get props => [items];
}
