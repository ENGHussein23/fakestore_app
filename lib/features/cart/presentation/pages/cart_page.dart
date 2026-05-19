import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../bloc/cart_bloc.dart';
import '../bloc/cart_state.dart';
import '../bloc/cart_event.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: Padding(
        padding: EdgeInsets.all(8.w),
        child: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            if (state is CartInitial || (state is CartUpdated && state.items.isEmpty)) {
              return const Center(child: Text('Cart is empty'));
            } else if (state is CartUpdated) {
              final items = state.items;

              return Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final cartItem = items[index];

                        return Card(
                          key: ValueKey(cartItem.product.id), // <- unique key fixes rebuild
                          margin: EdgeInsets.symmetric(vertical: 6.h, horizontal: 4.w),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.w),
                            child: Row(
                              children: [
                                CachedNetworkImage(
                                  imageUrl:  cartItem.product.image,
                                  width: 60.w,
                                  height: 60.h,
                                  fit: BoxFit.cover,
                                  placeholder: (_, __) => const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white54,
                                    ),
                                  ),
                                  errorWidget: (_, __, ___) => const Icon(
                                    Icons.token,
                                    color: Colors.white54,
                                    size: 20,
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        cartItem.product.title,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        '\$${cartItem.product.price}',
                                        style: TextStyle(
                                            fontSize: 14.sp,
                                            color: Colors.green[700]),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.remove),
                                      onPressed: () {
                                        print("Minus pressed for ${cartItem.product.title}, quantity: ${cartItem.quantity}");
                                        context.read<CartBloc>().add(
                                          UpdateQuantity(
                                            product: cartItem.product,
                                            quantity: cartItem.quantity - 1,
                                          ),
                                        );
                                      },
                                    ),
                                    Text('${cartItem.quantity}', style: TextStyle(fontSize: 16.sp)),
                                    IconButton(
                                      icon: const Icon(Icons.add),
                                      onPressed: () {
                                        print("Plus pressed for ${cartItem.product.title}, quantity: ${cartItem.quantity}");
                                        context.read<CartBloc>().add(
                                          UpdateQuantity(
                                            product: cartItem.product,
                                            quantity: cartItem.quantity + 1,
                                          ),
                                        );
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete),
                                      onPressed: () {
                                        print("Delete pressed for ${cartItem.product.title}");
                                        context.read<CartBloc>().add(
                                          RemoveFromCart(cartItem.product),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8.w),
                    child: Column(
                      children: [
                        Text(
                          'Total: \$${state.total.toStringAsFixed(2)}',
                          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10.h),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Checkout pressed!')),
                              );
                            },
                            child: const Text('Proceed to Checkout'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
