import 'package:equatable/equatable.dart';
import 'package:fakestore_app/features/products/data/models/product_model.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class AddToCart extends CartEvent {
  final ProductModel product;

  const AddToCart(this.product);

  @override
  List<Object?> get props => [product];
}

class RemoveFromCart extends CartEvent {
  final ProductModel product;

  const RemoveFromCart(this.product);

  @override
  List<Object?> get props => [product];
}

class UpdateQuantity extends CartEvent {
  final ProductModel product;
  final int quantity;

  const UpdateQuantity({required this.product, required this.quantity});

  @override
  List<Object?> get props => [product, quantity];
}
