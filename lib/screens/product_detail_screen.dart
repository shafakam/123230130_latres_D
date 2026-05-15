import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../models/product.dart';
import '../services/cart_service.dart';
import '../widgets/product_image.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({
    super.key,
    required this.username,
    required this.product,
    this.initialQuantity = 1,
    this.updateExistingCart = false,
  });

  final String username;
  final Product product;
  final int initialQuantity;
  final bool updateExistingCart;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final _cartService = CartService();
  int _quantity = 1;

  @override
  void initState() {
    super.initState();
    _quantity = widget.initialQuantity.clamp(1, widget.product.stock).toInt();
  }

  void _increaseQuantity() {
    if (_quantity >= widget.product.stock) return;
    setState(() => _quantity++);
  }

  void _decreaseQuantity() {
    if (_quantity <= 1) return;
    setState(() => _quantity--);
  }

  Future<void> _addToCart() async {
    if (widget.updateExistingCart) {
      await _cartService.setProductQuantity(
        username: widget.username,
        product: widget.product,
        quantity: _quantity,
      );
    } else {
      await _cartService.addToCart(
        username: widget.username,
        product: widget.product,
        quantity: _quantity,
      );
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.updateExistingCart
              ? 'Quantity ${widget.product.title} diperbarui'
              : '${widget.product.title} ditambahkan ke cart',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Hero(
            tag: 'product-${product.id}',
            child: ProductImage(
              imageUrl: product.images.isNotEmpty
                  ? product.images.first
                  : product.thumbnail,
              size: 260,
              borderRadius: 8,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            product.title,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text('${product.brand} • ${product.category}'),
          const SizedBox(height: 14),
          Row(
            children: [
              Text(
                '\$${product.price.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Spacer(),
              const Icon(Icons.star, color: Colors.amber),
              const SizedBox(width: 4),
              Text(product.rating.toStringAsFixed(1)),
            ],
          ),
          const SizedBox(height: 16),
          _InfoRow(label: 'Stok', value: '${product.stock} item'),
          _InfoRow(
            label: 'Diskon',
            value: '${product.discountPercentage.toStringAsFixed(1)}%',
          ),
          const SizedBox(height: 16),
          Text(
            'Deskripsi',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(product.description),
          const SizedBox(height: 24),
          Row(
            children: [
              Text(
                'Quantity',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              IconButton.filledTonal(
                tooltip: 'Kurangi',
                onPressed: _quantity > 1 ? _decreaseQuantity : null,
                icon: const Icon(Icons.remove),
              ),
              SizedBox(
                width: 48,
                child: Text(
                  '$_quantity',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton.filledTonal(
                tooltip: 'Tambah',
                onPressed: _quantity < product.stock ? _increaseQuantity : null,
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: product.stock > 0 ? _addToCart : null,
            icon: Icon(
              widget.updateExistingCart
                  ? Icons.check_circle_outline
                  : Icons.add_shopping_cart,
            ),
            label: Text(
              widget.updateExistingCart ? 'Update Cart' : 'Add to Cart',
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
