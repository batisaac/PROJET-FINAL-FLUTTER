import '../models/product.dart';
import '../models/provider.dart';
import '../models/order.dart';
import '../models/carrier.dart';
import '../models/subscription.dart';
import '../models/stats.dart';
import 'mock_data.dart';

class ApiService {
  static final ApiService _instance = ApiService._();
  factory ApiService() => _instance;
  ApiService._();

  final MockData _mock = MockData();
  bool _useRealApi = false;

  bool get useRealApi => _useRealApi;
  void setUseRealApi(bool value) => _useRealApi = value;

  Future<void> initialize() async {
    await _mock.load();
  }

  // Auth
  Future<Map<String, dynamic>> login(String phone) async {
    if (_useRealApi) {
      // Future real API call
      await Future.delayed(const Duration(seconds: 1));
      return {'success': true, 'otp_simule': '1234'};
    }
    await Future.delayed(const Duration(seconds: 1));
    return {'success': true, 'otp_simule': '1234'};
  }

  Future<Map<String, dynamic>> verifyOtp(String phone, String otp) async {
    if (_useRealApi) {
      await Future.delayed(const Duration(seconds: 1));
      return {'success': true, 'token': 'real-token', 'user': {}};
    }
    await Future.delayed(const Duration(seconds: 1));
    return {
      'success': true,
      'token': 'demo-token-sira-2024',
      'user': {
        'id': 1,
        'nom': 'Koné Ibrahim',
        'email': 'kone.ibrahim@email.ci',
        'telephone': '+225 01 01 02 03 04',
        'roles': ['acheteur', 'fournisseur', 'admin'],
      },
    };
  }

  // Products
  List<Product> getProducts({String? categorie, String? query}) {
    if (query != null && query.isNotEmpty) return _mock.searchProduits(query);
    if (categorie != null) return _mock.getProduitsByCategorie(categorie);
    return _mock.produits;
  }

  Product? getProduct(int id) => _mock.getProduct(id);

  // Providers
  List<Provider> getProviders() => _mock.fournisseurs;
  Provider? getProvider(int id) => _mock.getProvider(id);

  // Orders
  List<Order> getOrders() => _mock.commandes;
  Order? getOrder(String id) => _mock.getOrder(id);

  // Carriers
  List<Carrier> getCarriers() => _mock.transporteurs;

  // Subscriptions
  List<Subscription> getSubscriptions() => _mock.abonnements;

  // Stats
  Stats? getStats() => _mock.statistiques;

  // Dashboard
  Map<String, dynamic> getDashboard() {
    return {
      'statistiques': _mock.statistiques,
      'produits': _mock.produits.take(5).toList(),
      'commandes': _mock.commandes.take(5).toList(),
      'fournisseurs': _mock.fournisseurs,
      'transporteurs': _mock.transporteurs,
    };
  }
}
