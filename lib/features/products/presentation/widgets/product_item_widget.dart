import 'package:fakestore_app/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:fakestore_app/features/cart/presentation/bloc/cart_event.dart';
import 'package:fakestore_app/features/cart/presentation/bloc/cart_state.dart';
import 'package:fakestore_app/features/products/data/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductItemWidget extends StatelessWidget {
  final ProductModel product;
  const ProductItemWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(product.title),
        subtitle: Text("\$${product.price}"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Minus button
            IconButton(
              icon: const Icon(Icons.remove),
              onPressed: () {
                final quantity = context.read<CartBloc>().state is CartUpdated
                    ? (context.read<CartBloc>().state as CartUpdated)
                    .items
                    .firstWhere(
                      (item) => item.product.id == product.id,
                  orElse: () => CartItem(product: product, quantity: 0),
                )
                    .quantity
                    : 0;

                if (quantity > 1) {
                 context.read<CartBloc>().add(UpdateQuantity(
                  product: product,
                  quantity: quantity - 1
                ));

                } else if (quantity == 1) {
                  context.read<CartBloc>().add(RemoveFromCart(product));
                }
              },
            ),

            // Quantity Text (reactive)
            BlocBuilder<CartBloc, CartState>(
              builder: (context, state) {
                int qty = 0;
                if (state is CartUpdated) {
                  final item = state.items.firstWhere(
                          (element) => element.product.id == product.id,
                      orElse: () => CartItem(product: product, quantity: 0));
                  qty = item.quantity;
                }
                return Text('$qty');
              },
            ),

            // Plus button
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                final quantity = context.read<CartBloc>().state is CartUpdated
                    ? (context.read<CartBloc>().state as CartUpdated)
                    .items
                    .firstWhere(
                      (item) => item.product.id == product.id,
                  orElse: () => CartItem(product: product, quantity: 0),
                )
                    .quantity
                    : 0;

                context.read<CartBloc>().add(UpdateQuantity(
  product: product,
  quantity: quantity + 1,
));

              },
            ),
          ],
        ),
      ),
    );
  }
}
