import 'package:equatable/equatable.dart';
import '../../data/models/product_model.dart';

abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<ProductModel> products; // كل المنتجات
  final List<ProductModel> filteredProducts; // المعروض بعد الفلترة

  ProductLoaded({required this.products, List<ProductModel>? filteredProducts})
      : filteredProducts = filteredProducts ?? products;

  @override
  List<Object?> get props => [products, filteredProducts];
}

class ProductError extends ProductState {
  final String message;

  const ProductError(this.message);

  @override
  List<Object?> get props => [message];
}
