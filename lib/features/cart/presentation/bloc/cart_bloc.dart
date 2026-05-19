import 'package:fakestore_app/features/products/data/models/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final Box cartBox = Hive.box('cartBox');

  CartBloc() : super(CartInitial()) {
    // تحميل البيانات من Hive عند البداية
    List<CartItem> initialItems = [];
    final savedItems = cartBox.get('items', defaultValue: []);
    if (savedItems is List) {
      initialItems = savedItems
          .map((e) => CartItem.fromMap(Map<String, dynamic>.from(e)))
          .toList();
    }
    emit(CartUpdated(items: initialItems));

    // ADD TO CART
    on<AddToCart>((event, emit) {
      final currentItems =
      List<CartItem>.from(state is CartUpdated ? (state as CartUpdated).items : []);

      final index = currentItems.indexWhere((p) => p.product.id == event.product.id);
      if (index >= 0) {
        currentItems[index] =
            currentItems[index].copyWith(quantity: currentItems[index].quantity + 1);
      } else {
        currentItems.add(CartItem(product: event.product, quantity: 1));
      }

      emit(CartUpdated(items: currentItems));
      _saveToHive(currentItems);
    });

    // REMOVE FROM CART
    on<RemoveFromCart>((event, emit) {
      final currentItems =
      List<CartItem>.from(state is CartUpdated ? (state as CartUpdated).items : []);

      currentItems.removeWhere((p) => p.product.id == event.product.id);

      emit(CartUpdated(items: currentItems));
      _saveToHive(currentItems);
    });

    // UPDATE QUANTITY
    on<UpdateQuantity>((event, emit) {
      final currentItems =
      List<CartItem>.from(state is CartUpdated ? (state as CartUpdated).items : []);

      final index = currentItems.indexWhere((p) => p.product.id == event.product.id);
      if (index >= 0) {
        if (event.quantity <= 0) {
          currentItems.removeAt(index);
        } else {
          currentItems[index] =
              currentItems[index].copyWith(quantity: event.quantity);
        }
      }

      emit(CartUpdated(items: currentItems));
      _saveToHive(currentItems);
    });
  }

  void _saveToHive(List<CartItem> items) {
    final mapList = items.map((p) => p.toMap()).toList();
    cartBox.put('items', mapList);
  }
}
