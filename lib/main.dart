import 'package:ecommerce_app_with_bloc/features/product/presentation/bloc/product_bloc.dart';
import 'package:ecommerce_app_with_bloc/features/product/presentation/bloc/product_detail_bloc.dart';
import 'package:ecommerce_app_with_bloc/features/product/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'injection.dart' as di;
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/cart/presentation/bloc/cart_bloc.dart';
import 'features/wishlist/presentation/bloc/wishlist_bloc.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/cart/presentation/pages/cart_page.dart';
import 'features/wishlist/presentation/pages/wishlist_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<AuthBloc>()..add(AppStarted())),
        BlocProvider(create: (_) => di.sl<ProductBloc>()..add(FetchProducts())),
        BlocProvider(create: (_) => di.sl<ProductDetailBloc>()),
        BlocProvider(create: (_) => di.sl<CartBloc>()..add(LoadCart())),
        BlocProvider(create: (_) => di.sl<WishlistBloc>()..add(LoadWishlist())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'E-Commerce',
        theme: ThemeData(primarySwatch: Colors.blue),
        initialRoute: '/login',
        routes: {
          '/login': (_) => const LoginPage(),
          '/register': (_) => const RegisterPage(),
          '/home': (_) => const HomePage(),
          '/cart': (_) => const CartPage(),
          '/wishlist': (_) => const WishlistPage(),
        },
      ),
    );
  }
}
