import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/cart_service.dart';
import '../widgets/product_image.dart';
import 'product_detail_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key, required this.username});

  final String username;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _cartService = CartService();

  List<CartItem> get _items => _cartService.getItemsByUsername(widget.username);

  double get _total {
    return _items.fold(0, (total, item) => total + item.subtotal);
  }

  Future<void> _remove(CartItem item) async {
    await _cartService.removeItem(
      username: widget.username,
      productId: item.productId,
    );
    setState(() {});
  }

  Future<void> _changeQuantity(CartItem item, int quantity) async {
    await _cartService.updateQuantity(item: item, quantity: quantity);
    setState(() {});
  }

  Future<void> _openDetail(CartItem item) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProductDetailScreen(
          username: widget.username,
          product: Product.fromCartJson(item.toJson()),
          initialQuantity: item.quantity,
          updateExistingCart: true,
        ),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: items.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Cart masih kosong. Tambahkan produk dari halaman Home.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
              itemBuilder: (context, index) {
                final item = items[index];
                return Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () => _openDetail(item),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          ProductImage(imageUrl: item.thumbnail),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Subtotal: \$${item.subtotal.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    color: AppColors.ink,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    IconButton.filledTonal(
                                      tooltip: 'Kurangi quantity',
                                      visualDensity: VisualDensity.compact,
                                      onPressed: item.quantity > 1
                                          ? () => _changeQuantity(
                                              item,
                                              item.quantity - 1,
                                            )
                                          : null,
                                      icon: const Icon(Icons.remove),
                                    ),
                                    SizedBox(
                                      width: 36,
                                      child: Text(
                                        '${item.quantity}',
                                        textAlign: TextAlign.center,
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleMedium,
                                      ),
                                    ),
                                    IconButton.filledTonal(
                                      tooltip: 'Tambah quantity',
                                      visualDensity: VisualDensity.compact,
                                      onPressed: item.quantity < item.stock
                                          ? () => _changeQuantity(
                                              item,
                                              item.quantity + 1,
                                            )
                                          : null,
                                      icon: const Icon(Icons.add),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Hapus item',
                            onPressed: () => _remove(item),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemCount: items.length,
            ),
      bottomSheet: items.isEmpty
          ? null
          : SafeArea(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: AppColors.skyLight)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Total'),
                          Text(
                            '\$${_total.toStringAsFixed(2)}',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w900),
                          ),
                        ],
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.receipt_long_outlined),
                      label: const Text('Checkout'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
