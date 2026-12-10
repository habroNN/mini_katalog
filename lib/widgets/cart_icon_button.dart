import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../state/cart_controller.dart';

/// Üzerinde sepetteki ürün sayısını gösteren sepet butonu.
/// Sepet her değiştiğinde rozet kendiliğinden güncellenir.
class CartIconButton extends StatelessWidget {
  const CartIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    final CartController cart = CartController.instance;

    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        final int count = cart.totalCount;
        return IconButton(
          tooltip: 'Sepet',
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            Navigator.pushNamed(context, AppRoutes.cart);
          },
          icon: Badge(
            isLabelVisible: count > 0,
            label: Text('$count'),
            child: const Icon(Icons.shopping_bag_outlined),
          ),
        );
      },
    );
  }
}
