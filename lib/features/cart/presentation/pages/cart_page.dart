import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/cart_bloc.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});
  @override
  Widget build(BuildContext context) {
    context.read<CartBloc>().add(LoadCart());
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: BlocBuilder<CartBloc, CartState>(builder: (context, state) {
        if (state is CartLoading) return const Center(child: CircularProgressIndicator());
        if (state is CartLoaded) {
          final items = state.items;
          if (items.isEmpty) return const Center(child: Text('Cart empty'));
          final total = items.fold<double>(0, (sum, it) => sum + it.product.price * it.quantity);
          return Column(children: [
            Expanded(child: ListView.builder(itemCount: items.length, itemBuilder: (_, i) {
              final it = items[i];
              return ListTile(
                leading: Image.network(it.product.thumbnail, width: 60, height: 60, fit: BoxFit.cover),
                title: Text(it.product.title),
                subtitle: Text('Qty: ${it.quantity}  •  \$${it.product.price}'),
                trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => context.read<CartBloc>().add(RemoveFromCart(it.product))),
              );
            })),
            Padding(padding: const EdgeInsets.all(16), child: Text('Total: \$${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20))),
          ]);
        }
        return const SizedBox.shrink();
      }),
    );
  }
}
