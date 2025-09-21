import 'package:ecommerce_app_with_bloc/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:ecommerce_app_with_bloc/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecommerce_app_with_bloc/features/wishlist/presentation/bloc/wishlist_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/product_model.dart';
import '../bloc/product_bloc.dart';
import 'product_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final searchController = TextEditingController();
  final ScrollController _scroll = ScrollController();
  String? category;
  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 200) {
      context.read<ProductBloc>().add(FetchProducts(search: searchController.text.isEmpty ? null : searchController.text, category: category));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(onPressed: () => Navigator.pushNamed(context, '/wishlist'), icon: const Icon(Icons.favorite)),
          IconButton(onPressed: () => Navigator.pushNamed(context, '/cart'), icon: const Icon(Icons.shopping_cart)),
          IconButton(onPressed: () {
            context.read<AuthBloc>().add(LogoutRequested());
            Navigator.pushReplacementNamed(context, '/login');
          }, icon: const Icon(Icons.logout)),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: searchController,
                  decoration: InputDecoration(hintText: 'Search...', prefixIcon: const Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),
                  onSubmitted: (v) => context.read<ProductBloc>().add(FetchProducts(search: v, category: category, refresh: true)),
                ),
              ),
              const SizedBox(width: 8),
              DropdownButton<String>(
                hint: const Text('Category'),
                value: category,
                items: const [
                  DropdownMenuItem(value: 'smartphones', child: Text('smartphones')),
                  DropdownMenuItem(value: 'laptops', child: Text('laptops')),
                  DropdownMenuItem(value: 'fragrances', child: Text('fragrances')),
                  DropdownMenuItem(value: 'skincare', child: Text('skincare')),
                  DropdownMenuItem(value: 'groceries', child: Text('groceries')),
                  DropdownMenuItem(value: 'home-decoration', child: Text('home-decoration')),
                ],
                onChanged: (v) {
                  setState(() => category = v);
                  context.read<ProductBloc>().add(FetchProducts(search: searchController.text.isEmpty ? null : searchController.text, category: v, refresh: true));
                },
              )
            ]),
          ),
          Expanded(
            child: BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                if (state is ProductLoading && (state.products.isEmpty)) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ProductLoaded || state is ProductLoading) {
                  final products = state is ProductLoaded ? state.products : (state as ProductLoading).products;
                  if (products.isEmpty) return const Center(child: Text('No products'));
                  return ListView.builder(
                    controller: _scroll,
                    itemCount: products.length,
                    itemBuilder: (_, i) {
                      final Product p = products[i];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        child: ListTile(
                          leading: Image.network(p.thumbnail, width: 60, height: 60, fit: BoxFit.cover),
                          title: Text(p.title),
                          subtitle: Text('\$${p.price}'),
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailPage(productId: p.id))),
                          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                            IconButton(icon: const Icon(Icons.favorite_border), onPressed: () => context.read<WishlistBloc>().add(AddToWishlist(p))),
                            IconButton(icon: const Icon(Icons.shopping_cart_outlined), onPressed: () => context.read<CartBloc>().add(AddToCart(p))),
                          ]),
                        ),
                      );
                    },
                  );
                } else if (state is ProductEmpty) {
                  return const Center(child: Text('No products found'));
                } else if (state is ProductError) {
                  return Center(child: Text('Error: ${state.message}'));
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
