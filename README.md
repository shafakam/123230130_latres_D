# Shopiee

Aplikasi Flutter toko online untuk latihan responsi IF-D. Aplikasi mengambil data produk dari `https://dummyjson.com/products`, memakai login session, dan menyimpan cart berdasarkan username.

## Fitur

- Login dengan username bebas dan password NIM.
- Session login tersimpan memakai Shared Preferences.
- User yang masih login langsung masuk ke halaman utama saat aplikasi dibuka lagi.
- Bottom navigation berisi Home dan Profile.
- Home menampilkan username aktif, tombol cart, dan daftar produk dari API eksternal.
- Detail produk menampilkan informasi produk, kontrol quantity, dan tombol Add to Cart.
- Cart menyimpan produk per username memakai Hive.
- Profile menampilkan username, deskripsi aplikasi, dan tombol logout.

## Password NIM

Password default ada di:

`lib/core/app_constants.dart`

Password default sudah diset ke NIM `123230130`. Username login default terisi `shaka`, tetapi masih bisa diganti dari form login. Alternatifnya, jalankan aplikasi dengan:

```bash
flutter run --dart-define=NIM_PASSWORD=NIM_KAMU
```

## Struktur Folder

```text
lib/
├── core/
│   └── app_constants.dart
├── models/
│   ├── cart_item.dart
│   └── product.dart
├── screens/
│   ├── auth_gate.dart
│   ├── cart_screen.dart
│   ├── home_screen.dart
│   ├── login_screen.dart
│   ├── main_screen.dart
│   ├── product_detail_screen.dart
│   └── profile_screen.dart
├── services/
│   ├── cart_service.dart
│   ├── product_service.dart
│   └── session_service.dart
├── widgets/
│   └── product_image.dart
└── main.dart
```

## Penjelasan Folder

- `core`: berisi konstanta aplikasi seperti nama app, endpoint API, nama Hive box, key session, dan password NIM.
- `models`: berisi bentuk data `Product` dari API dan `CartItem` dari local database.
- `services`: berisi logic akses API, Shared Preferences, dan Hive.
- `screens`: berisi halaman aplikasi.
- `widgets`: berisi widget reusable, misalnya gambar produk.

## Library

- `http` untuk mengambil produk dari API eksternal.
- `shared_preferences` untuk menyimpan session username.
- `hive` dan `hive_flutter` untuk menyimpan cart lokal per username.

## Menjalankan Project

```bash
flutter pub get
flutter run
```
