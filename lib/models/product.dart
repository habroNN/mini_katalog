/// Katalogdaki bir ürünü temsil eden veri modeli.
///
/// Veri, `assets/data/products.json` dosyasından (API simülasyonu)
/// okunur ve [Product.fromJson] ile nesneye dönüştürülür.
class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;

  /// API'den gelen biçimlendirilmiş fiyat metni (ör. "$1,599").
  final String price;
  final String currency;

  /// Ürün görselinin asset yolu (ör. "assets/images/products/iphone.jpg").
  final String image;

  /// Ürüne ait teknik özellikler (ör. {"chip": "A17 Pro"}).
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.currency,
    required this.image,
    required this.specs,
  });

  /// JSON (Map) verisinden [Product] nesnesi oluşturur.
  factory Product.fromJson(Map<String, dynamic> json) {
    final rawSpecs = json['specs'] as Map<String, dynamic>? ?? const {};

    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      tagline: json['tagline'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: json['price'] as String? ?? r'$0',
      currency: json['currency'] as String? ?? 'USD',
      image: json['image'] as String? ?? '',
      specs: rawSpecs.map((key, value) => MapEntry(key, value.toString())),
    );
  }

  /// [Product] nesnesini tekrar JSON (Map) biçimine çevirir.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'tagline': tagline,
      'description': description,
      'price': price,
      'currency': currency,
      'image': image,
      'specs': specs,
    };
  }

  /// Fiyat metnini hesaplamalarda kullanılabilecek sayıya çevirir.
  /// "$2,499" -> 2499.0
  double get priceValue {
    final digits = price.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(digits) ?? 0;
  }
}
