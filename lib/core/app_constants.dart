class AppConstants {
  const AppConstants._();

  static const String appName = 'Shopiee';
  static const String productApiUrl = 'https://dummyjson.com/products';
  static const String cartBoxName = 'cart_items';
  static const String sessionUsernameKey = 'session_username';
  static const String defaultUsername = 'shaka';

  // Ganti defaultValue dengan NIM kamu, atau jalankan:
  // flutter run --dart-define=NIM_PASSWORD=NIM_KAMU
  static const String nimPassword = String.fromEnvironment(
    'NIM_PASSWORD',
    defaultValue: '123230130',
  );
}
