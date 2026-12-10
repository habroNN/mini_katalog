import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

/// Ürün verilerini sağlayan servis.
///
/// Gerçek bir sunucu yerine, eğitim kaynağındaki
/// (https://wantapi.com/products.php) verinin bir kopyası olan
/// `assets/data/products.json` dosyası okunur (JSON simülasyonu).
class ProductService {
  static const String _productsPath = 'assets/data/products.json';

  Future<List<Product>> fetchProducts() async {
    // Ağ isteğini taklit etmek için kısa bir gecikme.
    await Future<void>.delayed(const Duration(milliseconds: 400));

    final String rawJson = await rootBundle.loadString(_productsPath);
    final Map<String, dynamic> decoded =
        jsonDecode(rawJson) as Map<String, dynamic>;
    final List<dynamic> data = decoded['data'] as List<dynamic>;

    return data
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
