import 'package:ecommerce_app_with_bloc/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecommerce_app_with_bloc/features/wishlist/presentation/bloc/wishlist_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/product_detail_bloc.dart';
import '../../data/models/product_model.dart';

class ProductDetailPage extends StatefulWidget {
  final int productId;
  const ProductDetailPage({super.key, required this.productId});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProductDetailBloc>().add(LoadProductDetail(widget.productId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocBuilder<ProductDetailBloc, ProductDetailState>(
        builder: (context, state) {
          if (state is ProductDetailLoading) return const Center(child: CircularProgressIndicator());
          if (state is ProductDetailLoaded) {
            final Product p = state.product;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Image.network(p.thumbnail, height: 220, width: double.infinity, fit: BoxFit.cover),
                const SizedBox(height: 12),
                Text(p.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('\$${p.price}', style: const TextStyle(fontSize: 18, color: Colors.green)),
                const SizedBox(height: 8),
                if (p.rating != null) Row(children: [const Icon(Icons.star, color: Colors.amber), const SizedBox(width: 6), Text(p.rating!.toString())]),
                const SizedBox(height: 12),
                Text(p.description),
                const SizedBox(height: 16),
                Row(children: [
                  ElevatedButton.icon(icon: const Icon(Icons.shopping_cart), label: const Text('Add to Cart'), onPressed: () => context.read<CartBloc>().add(AddToCart(p))),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(icon: const Icon(Icons.favorite), label: const Text('Wishlist'), onPressed: () => context.read<WishlistBloc>().add(AddToWishlist(p))),
                ]),
              ]),
            );
          }
          if (state is ProductDetailError) return Center(child: Text('Error: ${state.message}'));
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
