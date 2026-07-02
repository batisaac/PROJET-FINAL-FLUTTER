import 'dart:math';
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/order.dart';
import '../models/provider.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class SupplierDashboardScreen extends StatefulWidget {
  final int supplierId;
  const SupplierDashboardScreen({super.key, required this.supplierId});

  @override
  State<SupplierDashboardScreen> createState() => _SupplierDashboardScreenState();
}

class _SupplierDashboardScreenState extends State<SupplierDashboardScreen>
    with SingleTickerProviderStateMixin {
  final ApiService _api = ApiService();
  late TabController _tabController;

  Provider? _supplier;
  List<Product> _myProducts = [];
  final List<Product> _addedProducts = [];
  List<Order> _receivedOrders = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadData();
  }

  void _loadData() {
    _supplier = _api.getProvider(widget.supplierId);
    final allProducts = _api.getProducts();
    _myProducts = allProducts.where((p) => p.fournisseurId == widget.supplierId).toList();

    final myProductIds = _myProducts.map((p) => p.id).toSet();
    _receivedOrders = _api.getOrders().where((order) {
      return order.articles.any((a) => myProductIds.contains(a.produitId));
    }).toList();

    setState(() => _isLoading = false);
  }

  double _shareFromOrder(Order order) {
    final myProductIds = {..._myProducts.map((p) => p.id), ..._addedProducts.map((p) => p.id)};
    double sum = 0;
    for (final article in order.articles) {
      if (myProductIds.contains(article.produitId)) {
        sum += article.total;
      }
    }
    return sum;
  }

  double get _totalBrut {
    double sum = 0;
    for (final order in _receivedOrders) {
      sum += _shareFromOrder(order);
    }
    return sum;
  }

  double get _commission => _totalBrut * 0.03;
  double get _net => _totalBrut - _commission;

  void _showAddProductForm() {
    final nameCtrl = TextEditingController();
    final priceCtrl = TextEditingController();
    final stockCtrl = TextEditingController();
    String selectedCategory = 'Textile & Vêtements';
    final allCategories = _api.getProducts().map((p) => p.categorie).toSet().toList()..sort();
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
            left: 20, right: 20, top: 20,
          ),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nouveau produit', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
                const SizedBox(height: 20),
                TextFormField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Nom du produit'),
                  validator: (v) => v == null || v.isEmpty ? 'Requis' : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: selectedCategory,
                  decoration: const InputDecoration(labelText: 'Catégorie'),
                  items: allCategories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                  onChanged: (v) => setSheetState(() => selectedCategory = v ?? selectedCategory),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: priceCtrl,
                        decoration: const InputDecoration(labelText: 'Prix unitaire (FCFA)'),
                        keyboardType: TextInputType.number,
                        validator: (v) => v == null || v.isEmpty ? 'Requis' : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: stockCtrl,
                        decoration: const InputDecoration(labelText: 'Stock'),
                        keyboardType: TextInputType.number,
                        validator: (v) => v == null || v.isEmpty ? 'Requis' : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (!formKey.currentState!.validate()) return;
                      final newId = 1000 + _addedProducts.length + Random().nextInt(9999);
                      final product = Product(
                        id: newId,
                        nom: nameCtrl.text,
                        categorie: selectedCategory,
                        prix: double.tryParse(priceCtrl.text) ?? 0,
                        unite: 'pièce',
                        image: '',
                        note: 0,
                        description: '',
                        fournisseurId: widget.supplierId,
                        stock: int.tryParse(stockCtrl.text) ?? 0,
                        origine: _supplier?.adresse ?? '',
                        bio: false,
                      );
                      setState(() => _addedProducts.add(product));
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${product.nom} ajouté ✓'),
                          behavior: SnackBarBehavior.floating,
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    child: const Text('Ajouter le produit'),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Espace Fournisseur')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final allProducts = [..._myProducts, ..._addedProducts];

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Espace Fournisseur', style: TextStyle(fontSize: 18)),
            if (_supplier != null)
              Text(_supplier!.nom, style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary)),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppTheme.royalBlue,
          labelColor: AppTheme.royalBlue,
          unselectedLabelColor: AppTheme.textSecondary,
          labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
          tabs: const [
            Tab(icon: Icon(Icons.inventory_2_outlined, size: 20), text: 'Produits'),
            Tab(icon: Icon(Icons.receipt_long_outlined, size: 20), text: 'Commandes'),
            Tab(icon: Icon(Icons.trending_up, size: 20), text: 'Revenus'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildProductsTab(allProducts),
          _buildOrdersTab(),
          _buildRevenueTab(),
        ],
      ),
    );
  }

  Widget _buildProductsTab(List<Product> products) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _showAddProductForm,
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Ajouter un produit'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.gold,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
        ),
        if (products.isEmpty)
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inventory_2_outlined, size: 64, color: AppTheme.textLight),
                  const SizedBox(height: 12),
                  Text('Aucun produit', style: TextStyle(fontSize: 16, color: AppTheme.textSecondary)),
                ],
              ),
            ),
          )
        else
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: products.length,
              itemBuilder: (_, index) => _buildProductCard(products[index], index),
            ),
          ),
      ],
    );
  }

  Widget _buildProductCard(Product product, int index) {
    final isNew = index >= _myProducts.length;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(
                color: AppTheme.royalBlue.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.inventory_2_outlined, color: AppTheme.royalBlue, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(product.nom, style: const TextStyle(fontWeight: FontWeight.w600, color: AppTheme.textPrimary, fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
                      ),
                      if (isNew)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppTheme.success.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text('Nouveau', style: TextStyle(fontSize: 10, color: AppTheme.success, fontWeight: FontWeight.w600)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text('${product.prix.toStringAsFixed(0)} FCFA', style: const TextStyle(fontSize: 12, color: AppTheme.royalBlue, fontWeight: FontWeight.w600)),
                      const SizedBox(width: 12),
                      Text('/ ${product.unite}', style: TextStyle(fontSize: 12, color: AppTheme.textLight)),
                      if (product.stock > 0) ...[
                        const SizedBox(width: 12),
                        Text('Stock: ${product.stock}', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                      ],
                      const Spacer(),
                      Text(product.categorie, style: TextStyle(fontSize: 11, color: AppTheme.textLight)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersTab() {
    if (_receivedOrders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long_outlined, size: 64, color: AppTheme.textLight),
            const SizedBox(height: 12),
            Text('Aucune commande reçue', style: TextStyle(fontSize: 16, color: AppTheme.textSecondary)),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _receivedOrders.length,
      itemBuilder: (_, index) => _buildOrderCard(_receivedOrders[index]),
    );
  }

  Widget _buildOrderCard(Order order) {
    final escrowSteps = [
      _EscrowStep(Icons.lock_outline, 'Fonds bloqués'),
      _EscrowStep(Icons.local_shipping, 'Expédié'),
      _EscrowStep(Icons.check_circle_outline, 'Libéré'),
    ];
    final stepIdx = order.statutEscrow.stepIndex;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.royalBlue.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.shopping_bag_outlined, color: AppTheme.royalBlue, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(order.id, style: const TextStyle(fontWeight: FontWeight.w600, color: AppTheme.textPrimary, fontSize: 13)),
                      Text(order.client, style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: order.isLivree ? AppTheme.success.withOpacity(0.12) : AppTheme.gold.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    order.statutLabel,
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: order.isLivree ? AppTheme.success : AppTheme.gold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(escrowSteps.length, (i) {
                final isActive = i <= stepIdx;
                final isLast = i == escrowSteps.length - 1;
                return Expanded(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(escrowSteps[i].icon, size: 16, color: isActive ? AppTheme.royalBlue : AppTheme.textLight),
                      if (!isLast)
                        Expanded(
                          child: Container(
                            height: 2,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            color: i < stepIdx ? AppTheme.royalBlue : AppTheme.border,
                          ),
                        ),
                    ],
                  ),
                );
              }),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(order.statutEscrow.label, style: TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRevenueTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Card(
            color: AppTheme.cream,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Container(
                    width: 64, height: 64,
                    decoration: BoxDecoration(
                      color: AppTheme.gold.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.account_balance_wallet, color: AppTheme.gold, size: 32),
                  ),
                  const SizedBox(height: 16),
                  Text('Aperçu des revenus', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
                  const SizedBox(height: 28),
                  _RevenueRow(label: 'Ventes brutes', amount: _totalBrut, color: AppTheme.textPrimary, isTotal: true),
                  const SizedBox(height: 12),
                  _RevenueRow(label: 'Commission SIRA (3%)', amount: -_commission, color: AppTheme.error),
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 4),
                  _RevenueRow(label: 'Net à recevoir', amount: _net, color: AppTheme.success, isTotal: true, bold: true),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (_receivedOrders.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info_outline, size: 18, color: AppTheme.royalBlue),
                        const SizedBox(width: 8),
                        Text('Détail des ventes', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ..._receivedOrders.map((order) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(order.id, style: TextStyle(fontSize: 13, color: AppTheme.textPrimary, fontWeight: FontWeight.w500)),
                          ),
                          Text('${_shareFromOrder(order).toStringAsFixed(0)} FCFA', style: TextStyle(fontSize: 13, color: AppTheme.success, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _RevenueRow extends StatelessWidget {
  final String label;
  final double amount;
  final Color color;
  final bool isTotal;
  final bool bold;
  const _RevenueRow({required this.label, required this.amount, required this.color, this.isTotal = false, this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(
          fontSize: isTotal ? 16 : 14,
          fontWeight: bold ? FontWeight.bold : FontWeight.w500,
          color: AppTheme.textSecondary,
        )),
        Text('${amount >= 0 ? '' : '-'}${amount.abs().toStringAsFixed(0)} FCFA', style: TextStyle(
          fontSize: isTotal ? 18 : 14,
          fontWeight: bold ? FontWeight.bold : FontWeight.w600,
          color: color,
        )),
      ],
    );
  }
}

class _EscrowStep {
  final IconData icon;
  final String label;
  const _EscrowStep(this.icon, this.label);
}
