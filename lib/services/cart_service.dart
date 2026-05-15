import 'package:hive/hive.dart';

import '../core/app_constants.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartService {
  Box get _box => Hive.box(AppConstants.cartBoxName);

  String _cartKey(String username, int productId) => '$username-$productId';

  Future<void> addToCart({
    required String username,
    required Product product,
    required int quantity,
  }) async {
    final key = _cartKey(username, product.id);
    final existing = _box.get(key);
    final existingQuantity = existing is Map
        ? CartItem.fromJson(existing).quantity
        : 0;
    final nextQuantity = (existingQuantity + quantity)
        .clamp(1, product.stock)
        .toInt();

    await _box.put(
      key,
      product.toCartJson(username: username, quantity: nextQuantity),
    );
  }

  Future<void> setProductQuantity({
    required String username,
    required Product product,
    required int quantity,
  }) async {
    final nextQuantity = quantity.clamp(1, product.stock).toInt();
    await _box.put(
      _cartKey(username, product.id),
      product.toCartJson(username: username, quantity: nextQuantity),
    );
  }

  List<CartItem> getItemsByUsername(String username) {
    return _box.values
        .whereType<Map>()
        .map(CartItem.fromJson)
        .where((item) => item.username == username)
        .toList()
      ..sort((a, b) => a.title.compareTo(b.title));
  }

  Future<void> removeItem({
    required String username,
    required int productId,
  }) async {
    await _box.delete(_cartKey(username, productId));
  }

  Future<void> updateQuantity({
    required CartItem item,
    required int quantity,
  }) async {
    final nextQuantity = quantity.clamp(1, item.stock).toInt();
    await _box.put(_cartKey(item.username, item.productId), {
      ...item.toJson(),
      'quantity': nextQuantity,
    });
  }
}
