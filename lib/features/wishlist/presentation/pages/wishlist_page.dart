import 'package:ecommerce_app_with_bloc/features/product/presentation/pages/product_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/wishlist_bloc.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});
  @override
  Widget build(BuildContext context) {
    context.read<WishlistBloc>().add(LoadWishlist());
    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: BlocBuilder<WishlistBloc, WishlistState>(builder: (context, state) {
        if (state is WishlistLoading) return const Center(child: CircularProgressIndicator());
        if (state is WishlistLoaded) {
          final items = state.items;
          if (items.isEmpty) return const Center(child: Text('Wishlist empty'));
          return ListView.builder(itemCount: items.length, itemBuilder: (_, i) {
            final p = items[i];
            return ListTile(
              leading: Image.network(p.thumbnail, width: 60, height: 60, fit: BoxFit.cover),
              title: Text(p.title),
              subtitle: Text('\$${p.price}'),
              trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => context.read<WishlistBloc>().add(RemoveFromWishlist(p))),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailPage(productId: p.id))),
            );
          });
        }
        return const SizedBox.shrink();
      }),
    );
  }
}
