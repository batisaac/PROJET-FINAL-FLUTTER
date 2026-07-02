import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon panier'),
        actions: [
          Consumer<CartProvider>(
            builder: (_, cart, __) => cart.isEmpty
              ? const SizedBox()
              : TextButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Vider le panier'),
                        content: const Text('Êtes-vous sûr de vouloir vider le panier ?'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
                          TextButton(
                            onPressed: () {
                              cart.clear();
                              Navigator.pop(context);
                            },
                            child: const Text('Vider', style: TextStyle(color: AppTheme.error)),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Text('Vider', style: TextStyle(color: AppTheme.error)),
                ),
          ),
        ],
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, _) {
          if (cart.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 80, color: AppTheme.textLight),
                  const SizedBox(height: 16),
                  Text('Votre panier est vide', style: TextStyle(fontSize: 18, color: AppTheme.textSecondary)),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Continuer mes achats'),
                  ),
                ],
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ...cart.items.map((item) => _CartItemCard(item: item)),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _SummaryRow(label: 'Sous-total', value: '${cart.subtotal.toStringAsFixed(0)} FCFA'),
                      const SizedBox(height: 8),
                      _SummaryRow(
                        label: 'Livraison',
                        value: cart.deliveryFees == 0 ? 'Offerte' : '${cart.deliveryFees.toStringAsFixed(0)} FCFA',
                        valueColor: cart.deliveryFees == 0 ? AppTheme.success : null,
                      ),
                      const Divider(height: 24),
                      _SummaryRow(
                        label: 'Total',
                        value: '${cart.total.toStringAsFixed(0)} FCFA',
                        isBold: true,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    cart.clear();
                    Navigator.pushNamed(context, '/order-confirmation');
                  },
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Confirmer la commande'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.gold,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final CartItem item;
  const _CartItemCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 72, height: 72,
              decoration: BoxDecoration(
                color: AppTheme.royalBlue.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(child: Icon(Icons.image_outlined, size: 32, color: AppTheme.royalBlue.withOpacity(0.3))),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.product.nom, style: const TextStyle(fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                  const SizedBox(height: 4),
                  Text('${item.product.prix.toStringAsFixed(0)} FCFA / ${item.product.unite}', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _MiniButton(icon: Icons.remove, onTap: () => cart.updateQuantity(item.product.id, item.quantity - 1)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.w600)),
                      ),
                      _MiniButton(icon: Icons.add, onTap: () => cart.updateQuantity(item.product.id, item.quantity + 1)),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Text('${item.total.toStringAsFixed(0)} FCFA', style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.royalBlue)),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () => cart.removeProduct(item.product.id),
                  child: Icon(Icons.close, size: 20, color: AppTheme.textLight),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _MiniButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28, height: 28,
        decoration: BoxDecoration(
          color: AppTheme.royalBlue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: AppTheme.royalBlue),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final Color? valueColor;
  const _SummaryRow({required this.label, required this.value, this.isBold = false, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: isBold ? 16 : 14, fontWeight: isBold ? FontWeight.w600 : FontWeight.normal, color: AppTheme.textSecondary)),
        Text(value, style: TextStyle(fontSize: isBold ? 18 : 14, fontWeight: isBold ? FontWeight.bold : FontWeight.w500, color: valueColor ?? AppTheme.textPrimary)),
      ],
    );
  }
}
