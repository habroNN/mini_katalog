import 'package:flutter/material.dart';

import '../models/product.dart';
import '../routes/app_routes.dart';
import '../state/cart_controller.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/empty_cart_view.dart';
import '../widgets/quantity_selector.dart';
import 'product_detail_screen.dart';

/// Sepet ekranı (simülasyon). Ürünler ListView.builder ile listelenir.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  void _checkout(BuildContext context, CartController cart) {
    final String total = formatPrice(cart.totalPrice);

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.check_circle, color: Colors.green, size: 48),
        title: const Text('Sipariş alındı'),
        content: Text(
          'Toplam $total tutarındaki siparişin oluşturuldu.\n\n'
          'Bu bir eğitim projesi olduğu için gerçek ödeme alınmaz.',
          textAlign: TextAlign.center,
        ),
        actions: [
          FilledButton(
            onPressed: () {
              cart.clear();
              Navigator.pop(dialogContext);
            },
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final CartController cart = CartController.instance;

    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        final List<CartItem> items = cart.items;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Sepetim'),
            actions: [
              if (!cart.isEmpty)
                TextButton(
                  onPressed: cart.clear,
                  child: const Text(
                    'Temizle',
                    style: TextStyle(color: Colors.redAccent),
                  ),
                ),
              const SizedBox(width: 8),
            ],
          ),
          body: cart.isEmpty
              ? const EmptyCartView()
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final CartItem item = items[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _CartItemTile(item: item, cart: cart),
                    );
                  },
                ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 18,
                          color: AppTheme.muted,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Bu bir eğitim projesidir, gerçek ödeme alınmaz.',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.muted,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!cart.isEmpty) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          'Toplam (${cart.totalCount} ürün)',
                          style: const TextStyle(fontSize: 15),
                        ),
                        const Spacer(),
                        Text(
                          formatPrice(cart.totalPrice),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: cart.isEmpty
                        ? null
                        : () => _checkout(context, cart),
                    child: const Text('Siparişi Tamamla'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Sepetteki bir ürün satırı (Card + ListTile).
/// Sola kaydırarak da silinebilir.
class _CartItemTile extends StatelessWidget {
  final CartItem item;
  final CartController cart;

  const _CartItemTile({required this.item, required this.cart});

  @override
  Widget build(BuildContext context) {
    final Product product = item.product;

    return Dismissible(
      key: ValueKey(product.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => cart.remove(product),
      background: Container(
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: EdgeInsets.only(right: 20),
            child: Icon(Icons.delete_outline, color: Colors.white),
          ),
        ),
      ),
      child: Card(
        child: ListTile(
          contentPadding: const EdgeInsets.fromLTRB(10, 6, 8, 6),
          // Named route yerine klasik Navigator.push + MaterialPageRoute
          // örneği. Ürün yine RouteSettings.arguments ile taşınır.
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const ProductDetailScreen(),
              settings: RouteSettings(
                name: AppRoutes.productDetail,
                arguments: product,
              ),
            ),
          ),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              product.image,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
              cacheWidth: 160,
            ),
          ),
          title: Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Text(
            product.price,
            style: const TextStyle(
              color: AppTheme.priceColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          trailing: QuantitySelector(
            compact: true,
            quantity: item.quantity,
            onDecrease: () => cart.decrease(product),
            onIncrease: () => cart.add(product),
          ),
        ),
      ),
    );
  }
}
