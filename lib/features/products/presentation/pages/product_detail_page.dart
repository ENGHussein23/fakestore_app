import 'package:cached_network_image/cached_network_image.dart';
import 'package:fakestore_app/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:fakestore_app/features/cart/presentation/bloc/cart_event.dart';
import 'package:fakestore_app/features/cart/presentation/bloc/cart_state.dart';
import 'package:fakestore_app/features/cart/presentation/pages/cart_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/product_model.dart';

class ProductDetailPage extends StatelessWidget {
  final ProductModel product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        centerTitle: true,
        actions: [
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              int itemCount = 0;
              if (state is CartUpdated) {
                itemCount = state.items.fold(0, (sum, item) => sum + item.quantity);
              }
              return Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartPage()),
                      );
                    },
                  ),
                  if (itemCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          '$itemCount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Center(

              child:
        CachedNetworkImage(
        imageUrl: product.image,
          fit: BoxFit.contain,
          height: 250.h,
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

            ),
            SizedBox(height: 16.h),
            // Title
            Text(
              product.title,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            // Price
            Text(
              '\$${product.price}',
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.green[700],
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12.h),
            // Description
            Text(
              product.description,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey[800],
              ),
            ),
            SizedBox(height: 15.h),

            // Reactive Quantity Controls
            BlocBuilder<CartBloc, CartState>(
              builder: (context, state) {
                int quantity = 0;
                if (state is CartUpdated) {
                  final item = state.items.firstWhere(
                          (element) => element.product.id == product.id,
                      orElse: () => CartItem(product: product, quantity: 0));
                  quantity = item.quantity;
                }

                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () {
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
                    Text(
                      '$quantity',
                      style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        if(quantity==0){
                          context.read<CartBloc>().add(AddToCart(product));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Added to Cart')),
                          );
                        }
                        else{

                          context.read<CartBloc>().add(UpdateQuantity(
                              product: product,
                              quantity: quantity + 1,
                            ));

                        }
                      },
                    ),
                    SizedBox(width: 16.w),
                    ElevatedButton.icon(
                      onPressed: () {
                        if(quantity==0){
                          context.read<CartBloc>().add(AddToCart(product));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Added to Cart')),
                          );
                        }
                      },
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text('Add to Cart'),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
