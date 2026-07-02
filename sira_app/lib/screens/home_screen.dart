import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../models/product.dart';
import '../providers/product_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/skeleton_loader.dart';
import '../widgets/product_badge.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const _HomeTab(),
    const _SearchTab(),
    const _OrdersTab(),
    const _ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search_outlined), activeIcon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), activeIcon: Icon(Icons.receipt_long), label: 'Commandes'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

class _HomeTab extends StatefulWidget {
  const _HomeTab();

  @override
  State<_HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<_HomeTab> {
  bool _isLoading = true;

  static const Map<String, IconData> _categoryIcons = {
    'Fruits & Légumes': Icons.eco,
    'Épicerie': Icons.inventory_2_outlined,
    'Textile & Vêtements': Icons.checkroom,
    'Électronique & Électroménager': Icons.electrical_services,
    'Cosmétiques & Hygiène': Icons.spa_outlined,
    'Matériaux de construction': Icons.construction,
    'Pièces automobiles': Icons.directions_car,
  };

  static const Map<String, Color> _categoryColors = {
    'Fruits & Légumes': Color(0xFF22C55E),
    'Épicerie': Color(0xFFA855F7),
    'Textile & Vêtements': Color(0xFF6366F1),
    'Électronique & Électroménager': Color(0xFF3B82F6),
    'Cosmétiques & Hygiène': Color(0xFFEC4899),
    'Matériaux de construction': Color(0xFFF97316),
    'Pièces automobiles': Color(0xFFEF4444),
  };

  Widget _buildCategoryList(ProductProvider provider) {
    final categories = provider.categories.where((c) => c != 'Tous').toList();
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 100,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: categories.map((category) => _CategoryCard(
            icon: _categoryIcons[category] ?? Icons.category,
            label: category,
            color: _categoryColors[category] ?? AppTheme.royalBlue,
          )).toList(),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _initLoad();
  }

  Future<void> _initLoad() async {
    final provider = Provider.of<ProductProvider>(context, listen: false);
    if (provider.allProducts.isEmpty) {
      provider.loadProducts();
    }
    await Future.delayed(const Duration(milliseconds: 600));
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () async {
          setState(() => _isLoading = true);
          productProvider.loadProducts();
          await Future.delayed(const Duration(milliseconds: 600));
          if (mounted) setState(() => _isLoading = false);
        },
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Bonjour,', style: TextStyle(fontSize: 14, color: AppTheme.textSecondary)),
                            Text(Provider.of<AuthProvider>(context).userName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
                          ],
                        ),
                        Consumer<CartProvider>(
                          builder: (_, cart, __) => Stack(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.shopping_cart_outlined, size: 28),
                                onPressed: () => Navigator.pushNamed(context, '/cart'),
                              ),
                              if (cart.uniqueItemCount > 0)
                                Positioned(
                                  right: 4, top: 4,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(color: AppTheme.gold, shape: BoxShape.circle),
                                    child: Text('${cart.uniqueItemCount}', style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
                                  ),
                                ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  Consumer<AuthProvider>(
                    builder: (_, auth, __) => auth.hasMultipleRoles
                      ? Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: AppTheme.background,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _RoleOption(
                                  label: 'Acheteur',
                                  isSelected: auth.roleActif == 'acheteur',
                                  onTap: () => auth.setRoleActif('acheteur'),
                                ),
                                const SizedBox(width: 3),
                                _RoleOption(
                                  label: 'Fournisseur',
                                  isSelected: auth.roleActif == 'fournisseur',
                                  onTap: () {
                                    auth.setRoleActif('fournisseur');
                                    final id = auth.userId;
                                    if (id != null) {
                                      Navigator.pushNamed(context, '/supplier-dashboard', arguments: id);
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                  ),
                  const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.royalBlue.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.local_shipping_outlined, color: AppTheme.royalBlue, size: 20),
                          const SizedBox(width: 8),
                          Text('Livraison offerte dès 30 000 FCFA', style: TextStyle(fontSize: 13, color: AppTheme.royalBlue, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text('Catégories', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            _buildCategoryList(productProvider),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Produits populaires', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Voir tout', style: TextStyle(color: AppTheme.royalBlue, fontWeight: FontWeight.w500)),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: _isLoading
                  ? SliverGrid(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.7,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) => const ProductCardSkeleton(),
                        childCount: 6,
                      ),
                    )
                  : productProvider.allProducts.isEmpty
                      ? SliverToBoxAdapter(
                          child: _EmptyPlaceholder(),
                        )
                      : SliverGrid(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.7,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final products = productProvider.allProducts;
                              if (index >= products.length) return null;
                              return _ProductCard(product: products[index]);
                            },
                            childCount: productProvider.allProducts.length,
                          ),
                        ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 80)),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _CategoryCard({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Provider.of<ProductProvider>(context, listen: false).setCategory(label),
      child: Container(
        width: 80,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: AppTheme.shadow, blurRadius: 10, offset: const Offset(0, 2))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 6),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: AppTheme.textPrimary)),
          ],
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Product product;
  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/product', arguments: product.id),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: AppTheme.shadow, blurRadius: 10, offset: const Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppTheme.royalBlue.withOpacity(0.05), AppTheme.royalBlueLight.withOpacity(0.1)],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Icon(Icons.image_outlined, size: 48, color: AppTheme.royalBlue.withOpacity(0.3)),
                      ),
                      ProductBadge(product: product),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.nom, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.textPrimary), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text('${product.prix.toStringAsFixed(0)} FCFA / ${product.unite}', style: const TextStyle(fontSize: 12, color: AppTheme.royalBlue, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Provider.of<CartProvider>(context, listen: false).addProduct(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${product.nom} ajouté au panier'),
                            duration: const Duration(seconds: 1),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Ajouter', style: TextStyle(fontSize: 12)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyPlaceholder extends StatelessWidget {
  const _EmptyPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.inventory_2_outlined, size: 64, color: AppTheme.textLight),
            const SizedBox(height: 16),
            Text('Aucune donnée disponible', style: TextStyle(fontSize: 16, color: AppTheme.textSecondary)),
          ],
        ),
      ),
    );
  }
}

class _SearchTab extends StatefulWidget {
  const _SearchTab();

  @override
  State<_SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<_SearchTab> {
  final _searchController = TextEditingController();
  bool _isAnalyzing = false;
  List<Product>? _imageResults;
  bool _isListening = false;
  final List<double> _waveformHeights = [0.3, 0.6, 0.4, 0.8, 0.5, 0.7, 0.4];
  Timer? _waveformTimer;
  bool _showHintBadge = true;
  bool _hintBadgeVisible = true;
  Timer? _hintPulseTimer;
  Timer? _hintDismissTimer;

  @override
  void initState() {
    super.initState();
    _hintPulseTimer = Timer.periodic(const Duration(milliseconds: 500), (_) {
      if (!mounted) return;
      setState(() => _hintBadgeVisible = !_hintBadgeVisible);
    });
    _hintDismissTimer = Timer(const Duration(seconds: 4), () {
      if (!mounted) return;
      setState(() => _showHintBadge = false);
      _hintPulseTimer?.cancel();
      _hintPulseTimer = null;
    });
  }

  void _dismissHintBadge() {
    if (_showHintBadge) {
      setState(() => _showHintBadge = false);
      _hintPulseTimer?.cancel();
      _hintPulseTimer = null;
      _hintDismissTimer?.cancel();
      _hintDismissTimer = null;
    }
  }

  @override
  void dispose() {
    _waveformTimer?.cancel();
    _searchController.dispose();
    _hintPulseTimer?.cancel();
    _hintDismissTimer?.cancel();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);
    if (image == null) return;

    // TODO V2: brancher un vrai service de reconnaissance d'image
    setState(() {
      _isAnalyzing = true;
      _imageResults = null;
    });

    await Future.delayed(const Duration(milliseconds: 1500));

    if (!mounted) return;
    final allProducts = Provider.of<ProductProvider>(context, listen: false).allProducts;
    final random = Random();
    final shuffled = [...allProducts]..shuffle(random);
    _imageResults = shuffled.take(4).toList();

    setState(() => _isAnalyzing = false);
  }

  void _showImageSourcePicker() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text('Recherche par image',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary)),
              ),
              ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.royalBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.photo_library,
                      color: AppTheme.royalBlue, size: 22),
                ),
                title: const Text('Choisir dans la galerie',
                    style: TextStyle(fontSize: 14)),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.royalBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.camera_alt,
                      color: AppTheme.royalBlue, size: 22),
                ),
                title: const Text('Prendre une photo',
                    style: TextStyle(fontSize: 14)),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _startListening() {
    // TODO V2: brancher speech_to_text
    setState(() => _isListening = true);

    _waveformTimer = Timer.periodic(const Duration(milliseconds: 150), (_) {
      if (!mounted) return;
      setState(() {
        for (int i = 0; i < _waveformHeights.length; i++) {
          _waveformHeights[i] = 0.2 + Random().nextDouble() * 0.8;
        }
      });
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      _waveformTimer?.cancel();
      _waveformTimer = null;

      const queries = ['riz', 'huile', 'poulet', 'pain', 'lait', 'sucre'];
      final query = queries[Random().nextInt(queries.length)];

      _imageResults = null;
      _searchController.text = query;
      Provider.of<ProductProvider>(context, listen: false).setSearchQuery(query);

      setState(() => _isListening = false);
    });
  }

  Widget _buildWaveform() {
    return SizedBox(
      height: 36,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Écoute...  ',
                style: TextStyle(fontSize: 13, color: AppTheme.textSecondary)),
            ...List.generate(_waveformHeights.length, (i) => Container(
              width: 4,
              height: 16 * _waveformHeights[i],
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                color: AppTheme.royalBlue,
                borderRadius: BorderRadius.circular(2),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyzingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 48, height: 48,
            child: CircularProgressIndicator(
                color: AppTheme.royalBlue, strokeWidth: 3),
          ),
          const SizedBox(height: 16),
          Text('Analyse de l\'image...',
              style: TextStyle(fontSize: 16, color: AppTheme.textSecondary)),
          const SizedBox(height: 6),
          const Text('(Fonctionnalité démo — V2 à venir)',
              style: TextStyle(fontSize: 12, color: AppTheme.textLight)),
        ],
      ),
    );
  }

  Widget _buildImageResults() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              const Icon(Icons.image_search,
                  size: 18, color: AppTheme.royalBlue),
              const SizedBox(width: 8),
              Text('Résultats recherche par image',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: _imageResults!.length,
            itemBuilder: (context, index) =>
                _ProductCard(product: _imageResults![index]),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchResults(ProductProvider provider) {
    return provider.products.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_off,
                    size: 64, color: AppTheme.textLight),
                const SizedBox(height: 16),
                Text('Aucun résultat',
                    style: TextStyle(
                        fontSize: 16, color: AppTheme.textSecondary)),
              ],
            ),
          )
        : GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: provider.products.length,
            itemBuilder: (context, index) =>
                _ProductCard(product: provider.products[index]),
          );
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              children: [
                Text('Rechercher', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
                const SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: AppTheme.shadow, blurRadius: 10, offset: const Offset(0, 2))],
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (v) {
                      productProvider.setSearchQuery(v);
                      if (_imageResults != null) {
                        setState(() => _imageResults = null);
                      }
                    },
                    decoration: InputDecoration(
                      hintText: 'Rechercher un produit...',
                      prefixIcon: const Icon(Icons.search, color: AppTheme.royalBlue),
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.mic,
                                  color: _isListening ? AppTheme.error : AppTheme.royalBlue,
                                ),
                                onPressed: () {
                                  _dismissHintBadge();
                                  if (!_isListening) _startListening();
                                },
                              ),
                              if (_showHintBadge && _hintBadgeVisible)
                                Positioned(
                                  top: -2, right: -2,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                    decoration: BoxDecoration(
                                      color: AppTheme.gold,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: const Text('Nouveau', style: TextStyle(fontSize: 8, color: Colors.white, fontWeight: FontWeight.bold)),
                                  ),
                                ),
                            ],
                          ),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.camera_alt_outlined, color: AppTheme.royalBlue),
                                onPressed: () {
                                  _dismissHintBadge();
                                  _showImageSourcePicker();
                                },
                              ),
                              if (_showHintBadge && _hintBadgeVisible)
                                Positioned(
                                  top: -2, right: -2,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                    decoration: BoxDecoration(
                                      color: AppTheme.gold,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: const Text('Nouveau', style: TextStyle(fontSize: 8, color: Colors.white, fontWeight: FontWeight.bold)),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppTheme.royalBlue, width: 2)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                _isListening
                  ? _buildWaveform()
                  : SizedBox(
                      height: 36,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: productProvider.categories.map((cat) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(cat, style: TextStyle(fontSize: 12, color: productProvider.selectedCategory == cat ? Colors.white : AppTheme.textSecondary)),
                            selected: productProvider.selectedCategory == cat,
                            onSelected: (_) => productProvider.setCategory(cat),
                            selectedColor: AppTheme.royalBlue,
                            checkmarkColor: Colors.white,
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: AppTheme.border)),
                          ),
                        )).toList(),
                      ),
                    ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: _isAnalyzing
              ? _buildAnalyzingState()
              : _imageResults != null
                  ? _buildImageResults()
                  : _buildSearchResults(productProvider),
          ),
        ],
      ),
    );
  }
}

class _OrdersTab extends StatelessWidget {
  const _OrdersTab();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Text('Mes commandes', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 5,
              itemBuilder: (context, index) => _OrderCard(index: index),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final int index;
  const _OrderCard({required this.index});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/order-tracking'),
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(
                  color: AppTheme.royalBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.receipt_long, color: AppTheme.royalBlue, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('CMD-2024-00${index + 1}', style: const TextStyle(fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                    const SizedBox(height: 4),
                    Text('${index + 1} article(s) · ${(20 + index * 15).toStringAsFixed(0)} FCFA', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: index == 0 ? AppTheme.gold.withOpacity(0.15) : AppTheme.success.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  index == 0 ? 'En cours' : 'Livrée',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: index == 0 ? AppTheme.gold : AppTheme.success),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab();

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 16),
          Center(
            child: Column(
              children: [
                Container(
                  width: 100, height: 100,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [AppTheme.royalBlue, AppTheme.royalBlueLight]),
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: AppTheme.royalBlue.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 5))],
                  ),
                  child: const Center(child: Icon(Icons.person, size: 50, color: Colors.white)),
                ),
                const SizedBox(height: 16),
                Text(auth.userName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
                Text(auth.userPhone, style: TextStyle(fontSize: 14, color: AppTheme.textSecondary)),
                if (auth.isAdmin)
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(color: AppTheme.gold.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
                    child: const Text('Administrateur', style: TextStyle(fontSize: 12, color: AppTheme.gold, fontWeight: FontWeight.w600)),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          _ProfileMenuItem(icon: Icons.person_outline, title: 'Mes informations', onTap: () {}),
          _ProfileMenuItem(icon: Icons.receipt_long_outlined, title: 'Mes commandes', onTap: () {}),
          _ProfileMenuItem(icon: Icons.location_on_outlined, title: 'Mes adresses', onTap: () {}),
          _ProfileMenuItem(icon: Icons.card_membership_outlined, title: 'Mon abonnement', onTap: () => Navigator.pushNamed(context, '/subscriptions')),
          _ProfileMenuItem(icon: Icons.favorite_outline, title: 'Mes favoris', onTap: () {}),
          if (auth.isAdmin) ...[
            const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: Divider()),
            _ProfileMenuItem(icon: Icons.dashboard_outlined, title: 'Dashboard admin', onTap: () => Navigator.pushNamed(context, '/admin'), isAdmin: true),
            _ProfileMenuItem(icon: Icons.store_outlined, title: 'Gestion fournisseurs', onTap: () => Navigator.pushNamed(context, '/providers'), isAdmin: true),
            _ProfileMenuItem(icon: Icons.card_membership_outlined, title: 'Gestion abonnements', onTap: () => Navigator.pushNamed(context, '/subscriptions'), isAdmin: true),
            _ProfileMenuItem(icon: Icons.map_outlined, title: 'Carte des trajets', onTap: () => Navigator.pushNamed(context, '/route-map'), isAdmin: true),
          ],
          const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: Divider()),
          _ProfileMenuItem(icon: Icons.logout, title: 'Déconnexion', isDestructive: true, onTap: () {
            auth.logout();
            Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
          }),
        ],
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;
  final bool isAdmin;
  const _ProfileMenuItem({required this.icon, required this.title, required this.onTap, this.isDestructive = false, this.isAdmin = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 4),
      elevation: 0,
      color: Colors.transparent,
      child: ListTile(
        leading: Container(
          width: 40, height: 40,
          decoration: BoxDecoration(
            color: isDestructive ? AppTheme.error.withOpacity(0.1) : isAdmin ? AppTheme.gold.withOpacity(0.1) : AppTheme.royalBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: isDestructive ? AppTheme.error : isAdmin ? AppTheme.gold : AppTheme.royalBlue, size: 20),
        ),
        title: Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: isDestructive ? AppTheme.error : AppTheme.textPrimary)),
        trailing: Icon(Icons.chevron_right, color: AppTheme.textLight),
        onTap: onTap,
      ),
    );
  }
}

class _RoleOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _RoleOption({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.royalBlue : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }
}
