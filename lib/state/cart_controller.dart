import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// Sepetteki tek bir satır: ürün + adet.
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice => product.priceValue * quantity;
}

/// Basit sepet yönetimi (simülasyon).
///
/// Ek paket kullanmadan, Flutter'ın kendi [ChangeNotifier] sınıfıyla
/// yazılmıştır. Sepet değiştiğinde [notifyListeners] çağrılır ve
/// `ListenableBuilder` ile dinleyen widget'lar yeniden çizilir.
class CartController extends ChangeNotifier {
  CartController._();

  /// Uygulama genelinde tek bir sepet kullanılır.
  static final CartController instance = CartController._();

  final Map<int, CartItem> _items = {};

  List<CartItem> get items => List.unmodifiable(_items.values);

  bool get isEmpty => _items.isEmpty;

  /// Sepetteki toplam ürün adedi (rozet için).
  int get totalCount =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _items.values.fold(0, (sum, item) => sum + item.totalPrice);

  int quantityOf(Product product) => _items[product.id]?.quantity ?? 0;

  void add(Product product, {int quantity = 1}) {
    final existing = _items[product.id];
    if (existing == null) {
      _items[product.id] = CartItem(product: product, quantity: quantity);
    } else {
      existing.quantity += quantity;
    }
    notifyListeners();
  }

  void decrease(Product product) {
    final existing = _items[product.id];
    if (existing == null) return;

    if (existing.quantity > 1) {
      existing.quantity--;
    } else {
      _items.remove(product.id);
    }
    notifyListeners();
  }

  void remove(Product product) {
    _items.remove(product.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
