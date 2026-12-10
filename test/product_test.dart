import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/state/cart_controller.dart';
import 'package:mini_katalog/utils/formatters.dart';

void main() {
  final Map<String, dynamic> json = {
    'id': 6,
    'name': 'MacBook Pro 16"',
    'tagline': 'Mind-blowing. Head-turning.',
    'description': 'Test açıklaması',
    'price': r'$2,499',
    'currency': 'USD',
    'image': 'assets/images/products/macbook.jpg',
    'specs': {'chip': 'M3 Max', 'battery': '22 hrs'},
  };

  group('Product', () {
    test('fromJson alanları doğru okur', () {
      final product = Product.fromJson(json);
      expect(product.id, 6);
      expect(product.name, 'MacBook Pro 16"');
      expect(product.specs['chip'], 'M3 Max');
      expect(product.priceValue, 2499);
    });

    test('toJson -> fromJson aynı veriyi üretir', () {
      final product = Product.fromJson(json);
      final copy = Product.fromJson(product.toJson());
      expect(copy.toJson(), product.toJson());
    });
  });

  group('CartController', () {
    final cart = CartController.instance;
    final product = Product.fromJson(json);

    setUp(cart.clear);

    test('ürün ekleme, adet ve toplam fiyat', () {
      cart.add(product);
      cart.add(product, quantity: 2);
      expect(cart.totalCount, 3);
      expect(formatPrice(cart.totalPrice), r'$7,497');
    });

    test('azaltma son üründe sepetten çıkarır', () {
      cart.add(product);
      cart.decrease(product);
      expect(cart.isEmpty, isTrue);
    });
  });
}
