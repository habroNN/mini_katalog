# Mini Katalog Uygulaması

Flutter ile geliştirilmiş, temel seviyede bir **ürün katalog uygulaması**. Uygulamada ürünler bir kart ızgarasında (GridView) listelenir. Ürünler aranabilir ve kategoriye göre filtrelenebilir. Ürüne tıklanınca detay sayfası açılır, ürün sepete eklenebilir, sepetten sipariş tamamlanabilir (simülasyon).

Proje; widget yapısını, sayfa geçişlerini (Navigator ve Named Routes), Route Arguments ile veri taşımayı, model sınıfı (`fromJson` / `toJson`) ile JSON verisini okumayı, `GridView` / `ListView.builder` ile listelemeyi, basit state güncellemeyi ve asset yönetimini göstermek amacıyla hazırlanmıştır.

## Kullanılan Sürümler

| Araç | Sürüm |
| --- | --- |
| Flutter | **3.50.2** (stable kanal) |
| Dart | 3.14.2 |
| Paketler | Yalnızca `package:flutter/material.dart` (ekstra paket yok) |

> Not: Flutter 3.47 ve sonrasında `flutter create`, şablona `material_ui` paketini ekliyor. Proje yönergesi "ekstra paket kullanılmayacak" dediği için bu paket kaldırıldı ve Flutter SDK'nın kendi `material.dart` kütüphanesi kullanıldı. Bu kütüphane için çıkan "deprecated" bilgi uyarısı `analysis_options.yaml` içinde gizlendi.

## Özellikler

- **Ana sayfa:** arama kutusu, banner görseli, kategori filtreleri (Tümü, iPhone, Mac, iPad, Watch, AirPods, HomePod), `GridView` ile ürün kartları
- **Ürün detayı:** büyük görsel (Hero animasyonu), açıklama, özellik kutucukları, adet seçici ve "Sepete Ekle" butonu
- **Sepet:** `ListView.builder` ile ürün listesi, adet artırma/azaltma, sola kaydırarak silme, toplam tutar, "Siparişi Tamamla" (simülasyon) ve boş sepet ekranı
- **Sepet rozeti:** sepetteki ürün sayısı, üst çubuktaki sepet ikonunda anlık güncellenir

## Ekran Görüntüleri

| Ana Sayfa | Kategori Filtresi | Arama |
| :---: | :---: | :---: |
| ![Ana sayfa](screenshots/01_ana_sayfa.png) | ![Kategori filtresi](screenshots/02_kategori_filtre.png) | ![Arama](screenshots/03_arama.png) |

| Ürün Detayı | Ürün Özellikleri | Sepete Ekleme |
| :---: | :---: | :---: |
| ![Ürün detayı](screenshots/04_urun_detayi.png) | ![Ürün özellikleri](screenshots/05_urun_ozellikleri.png) | ![Sepete eklendi](screenshots/06_sepete_eklendi.png) |

| Sepet | Sipariş Onayı | Boş Sepet |
| :---: | :---: | :---: |
| ![Sepet](screenshots/07_sepet.png) | ![Sipariş onayı](screenshots/08_siparis_onay.png) | ![Boş sepet](screenshots/09_bos_sepet.png) |

## Çalıştırma Adımları

1. **Flutter SDK'yı kurun** (3.50.2 veya üzeri) ve kurulumu kontrol edin:
   ```bash
   flutter --version
   flutter doctor
   ```
2. **Projeyi bilgisayarınıza indirin:**
   ```bash
   git clone <bu-repository-url>
   cd mini_katalog
   ```
3. **Bağımlılıkları yükleyin:**
   ```bash
   flutter pub get
   ```
4. **Android Emulator'ü başlatın** (Android Studio > Device Manager) veya fiziksel Android cihazı USB hata ayıklama açık şekilde bağlayın. Bağlı cihazları görmek için:
   ```bash
   flutter devices
   ```
5. **Uygulamayı çalıştırın:**
   ```bash
   flutter run
   ```
   Cihaz seçmek için: `flutter run -d <cihaz-id>`. Tarayıcıda denemek için: `flutter run -d chrome`.
6. **(İsteğe bağlı) Testleri ve kod analizini çalıştırın:**
   ```bash
   flutter analyze
   flutter test
   ```
7. **(İsteğe bağlı) APK oluşturun:**
   ```bash
   flutter build apk --release
   ```
   Oluşan dosya: `build/app/outputs/flutter-apk/app-release.apk`

## Proje Klasör Yapısı

```
mini_katalog/
├── assets/
│   ├── data/
│   │   └── products.json        # Ürün verisi (JSON simülasyonu)
│   └── images/
│       ├── banner.png           # Ana sayfa banner görseli
│       └── products/            # Ürün görselleri (Image.asset)
├── lib/
│   ├── main.dart                # Uygulama girişi, MaterialApp ve Named Routes
│   ├── models/
│   │   └── product.dart         # Product modeli (fromJson / toJson)
│   ├── routes/
│   │   └── app_routes.dart      # Rota isimleri
│   ├── screens/
│   │   ├── home_screen.dart     # Ana sayfa: arama, filtre, GridView
│   │   ├── product_detail_screen.dart  # Ürün detayı (Route Arguments)
│   │   └── cart_screen.dart     # Sepet: ListView.builder
│   ├── services/
│   │   └── product_service.dart # JSON dosyasını okuyup modele çeviren servis
│   ├── state/
│   │   └── cart_controller.dart # Sepet state'i (ChangeNotifier)
│   ├── theme/
│   │   └── app_theme.dart       # Basit UI teması
│   ├── utils/
│   │   └── formatters.dart      # Fiyat biçimlendirme
│   └── widgets/                 # Tekrar kullanılan widget'lar
│       ├── cart_icon_button.dart
│       ├── empty_cart_view.dart
│       ├── product_card.dart
│       ├── quantity_selector.dart
│       └── spec_chip.dart
├── screenshots/                 # README'deki ekran görüntüleri
├── test/
│   └── product_test.dart        # Model ve sepet birim testleri
└── pubspec.yaml                 # Asset tanımları
```

## Konu – Kod Eşleşmesi

| Eğitim konusu | Projede kullanıldığı yer |
| --- | --- |
| Stateless / Stateful widget | `ProductCard` (Stateless), `HomeScreen` ve `ProductDetailScreen` (Stateful) |
| Text, Container, Row, Column, Padding, Expanded, Align | Tüm ekranlar ve `widgets/` klasörü |
| Card, ListTile, butonlar | `ProductCard`, sepet satırları (`Card` + `ListTile`), `FilledButton`, `OutlinedButton`, `IconButton` |
| Navigator.push / pop | Sepetteki ürüne tıklayınca `Navigator.push`, geri dönüşlerde ve sipariş penceresinde `Navigator.pop`, boş sepette `Navigator.popUntil` |
| MaterialPageRoute | `cart_screen.dart` içinde `Navigator.push(context, MaterialPageRoute(...))` |
| Named Routes | `main.dart` içindeki `routes` tablosu, `AppRoutes` ve `Navigator.pushNamed` |
| Route Arguments | `Navigator.pushNamed(..., arguments: product)` ve `ModalRoute.of(context)!.settings.arguments` |
| JSON ve model sınıfı, fromJson / toJson | `models/product.dart`, `services/product_service.dart` |
| ListView.builder | `screens/cart_screen.dart` |
| GridView ile ürün kartları | `screens/home_screen.dart` (`GridView.builder`) |
| Image.asset | Banner, ürün kartları, detay ve sepet görselleri |
| Arama ve filtreleme | `HomeScreen._filterProducts` |
| Basit state güncelleme | `setState` (arama, filtre, adet seçici) ve `CartController` (sepet ve rozet) |
| Asset yönetimi | `pubspec.yaml` > `flutter.assets` |

## Veri Kaynağı

Ürün verileri ve banner görseli, eğitim kapsamında verilen demo kaynaklardan alınmıştır:

- Banner görseli: https://wantapi.com/assets/banner.png
- Ürün verileri: https://wantapi.com/products.php

Uygulama internet bağlantısı gerektirmez. Veri, `assets/data/products.json` dosyasına kopyalanmış ve görsel adresleri yerel asset yollarıyla değiştirilmiştir (JSON simülasyonu). Bu kaynaklar **yalnızca eğitim ve demo amaçlıdır** ve gerçek bir e-ticaret altyapısını temsil etmez. Ürün adları ve markalar sahiplerine aittir.
