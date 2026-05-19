import 'package:equatable/equatable.dart';
import '../../data/models/product_model.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

// تحميل المنتجات من API
class FetchProducts extends ProductEvent {}

// فلترة المنتجات حسب البحث والفئة
class FilterProducts extends ProductEvent {
  final String category;
  final String searchQuery;

  const FilterProducts({this.category = 'all', this.searchQuery = ''});

  @override
  List<Object?> get props => [category, searchQuery];
}
