import 'package:fakestore_app/features/products/data/models/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_event.dart';
import 'product_state.dart';
import '../../data/repositories/product_repository_impl.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepositoryImpl repository;

  ProductBloc(this.repository) : super(ProductInitial()) {
    on<FetchProducts>((event, emit) async {
      emit(ProductLoading());
      try {
        final products = await repository.getProducts();
        emit(ProductLoaded(products: products));
      } catch (e) {
        emit(ProductError('Failed to fetch products: $e'));
      }
    });

    on<FilterProducts>((event, emit) {
      final currentState = state;
      if (currentState is ProductLoaded) {
        List<ProductModel> filtered = currentState.products;

        // تصفية حسب الفئة
        if (event.category != 'all') {
          filtered = filtered
              .where((p) =>
          p.category.toLowerCase() == event.category.toLowerCase())
              .toList();
        }

        // تصفية حسب البحث
        if (event.searchQuery.isNotEmpty) {
          final query = event.searchQuery.toLowerCase();
          filtered = filtered
              .where((p) => p.title.toLowerCase().contains(query))
              .toList();
        }

        emit(ProductLoaded(
          products: currentState.products,
          filteredProducts: filtered,
        ));
      }
    });
  }
}
