import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_app/features/home/home_screen.dart';
import 'package:mobile_app/features/scanner/scanner_screen.dart';
import 'package:mobile_app/features/cart/cart_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/scanner',
        builder: (context, state) => const ScannerScreen(),
      ),
      GoRoute(path: '/cart', builder: (context, state) => const CartScreen()),
    ],
  );
});
