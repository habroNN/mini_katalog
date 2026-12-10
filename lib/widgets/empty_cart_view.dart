import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../theme/app_theme.dart';

/// Sepet boşken gösterilen ekran.
class EmptyCartView extends StatelessWidget {
  const EmptyCartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.remove_shopping_cart_outlined,
              size: 64,
              color: AppTheme.muted,
            ),
            const SizedBox(height: 16),
            const Text(
              'Sepetin boş',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            const Text(
              'Ürünleri keşfetmek için alışverişe başla.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.muted),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () => Navigator.popUntil(
                context,
                ModalRoute.withName(AppRoutes.home),
              ),
              child: const Text('Alışverişe Başla'),
            ),
          ],
        ),
      ),
    );
  }
}
