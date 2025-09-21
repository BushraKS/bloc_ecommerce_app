import 'package:ecommerce_app_with_bloc/core/secret/secret.dart';
import 'package:ecommerce_app_with_bloc/features/product/data/product_repository_impl.dart';
import 'package:ecommerce_app_with_bloc/features/product/domain/product_repository.dart';
import 'package:ecommerce_app_with_bloc/features/product/presentation/bloc/product_bloc.dart';
import 'package:ecommerce_app_with_bloc/features/product/presentation/bloc/product_detail_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'core/utils/network_info.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/cart/data/cart_repository.dart';
import 'features/cart/presentation/bloc/cart_bloc.dart';
import 'features/wishlist/data/wishlist_repository.dart';
import 'features/wishlist/presentation/bloc/wishlist_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  final prefs = await SharedPreferences.getInstance();

  await Supabase.initialize(
    url: AppSecret.supbaseUrl,
    anonKey: AppSecret.supabaseAnonKey,
  );

  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => prefs);
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton(() => NetworkInfo(sl()));

  sl.registerLazySingleton(() => Supabase.instance.client);

  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<ProductRepository>(() => ProductRepositoryImpl(sl(), sl()));
  sl.registerLazySingleton(() => CartRepository(sl()));
  sl.registerLazySingleton(() => WishlistRepository(sl()));

  sl.registerFactory(() => AuthBloc(sl()));
  sl.registerFactory(() => ProductBloc(sl()));
  sl.registerFactory(() => ProductDetailBloc(sl()));
  sl.registerFactory(() => CartBloc(sl()));
  sl.registerFactory(() => WishlistBloc(sl()));
}
