import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../models/product.dart';
import '../models/provider.dart';
import '../models/order.dart';
import '../models/carrier.dart';
import '../models/subscription.dart';
import '../models/stats.dart';

class MockData {
  static final MockData _instance = MockData._();
  factory MockData() => _instance;
  MockData._();

  List<Product> _produits = [];
  List<Provider> _fournisseurs = [];
  List<Order> _commandes = [];
  List<Carrier> _transporteurs = [];
  List<Subscription> _abonnements = [];
  Stats? _statistiques;
  bool _loaded = false;

  bool get isLoaded => _loaded;

  Future<void> load() async {
    if (_loaded) return;

    try {
      final produitsStr = await rootBundle.loadString('assets/data/produits.json');
      _produits = (json.decode(produitsStr) as List).map((e) => Product.fromJson(e)).toList();
    } catch (e) {
      debugPrint('Erreur chargement produits.json: $e');
      _produits = [];
    }

    try {
      final fournisseursStr = await rootBundle.loadString('assets/data/fournisseurs.json');
      _fournisseurs = (json.decode(fournisseursStr) as List).map((e) => Provider.fromJson(e)).toList();
    } catch (e) {
      debugPrint('Erreur chargement fournisseurs.json: $e');
      _fournisseurs = [];
    }

    try {
      final commandesStr = await rootBundle.loadString('assets/data/commandes.json');
      _commandes = (json.decode(commandesStr) as List).map((e) => Order.fromJson(e)).toList();
    } catch (e) {
      debugPrint('Erreur chargement commandes.json: $e');
      _commandes = [];
    }

    try {
      final transporteursStr = await rootBundle.loadString('assets/data/transporteurs.json');
      _transporteurs = (json.decode(transporteursStr) as List).map((e) => Carrier.fromJson(e)).toList();
    } catch (e) {
      debugPrint('Erreur chargement transporteurs.json: $e');
      _transporteurs = [];
    }

    try {
      final abonnementsStr = await rootBundle.loadString('assets/data/abonnements.json');
      _abonnements = (json.decode(abonnementsStr) as List).map((e) => Subscription.fromJson(e)).toList();
    } catch (e) {
      debugPrint('Erreur chargement abonnements.json: $e');
      _abonnements = [];
    }

    try {
      final statsStr = await rootBundle.loadString('assets/data/statistiques.json');
      _statistiques = Stats.fromJson(json.decode(statsStr));
    } catch (e) {
      debugPrint('Erreur chargement statistiques.json: $e');
      _statistiques = null;
    }

    _loaded = true;
  }

  List<Product> get produits => _produits;
  List<Provider> get fournisseurs => _fournisseurs;
  List<Order> get commandes => _commandes;
  List<Carrier> get transporteurs => _transporteurs;
  List<Subscription> get abonnements => _abonnements;
  Stats? get statistiques => _statistiques;

  Product? getProduct(int id) {
    try { return _produits.firstWhere((p) => p.id == id); } catch (_) { return null; }
  }

  Provider? getProvider(int id) {
    try { return _fournisseurs.firstWhere((p) => p.id == id); } catch (_) { return null; }
  }

  Order? getOrder(String id) {
    try { return _commandes.firstWhere((o) => o.id == id); } catch (_) { return null; }
  }

  List<Product> searchProduits(String query) {
    if (query.isEmpty) return _produits;
    final q = query.toLowerCase();
    return _produits.where((p) =>
      p.nom.toLowerCase().contains(q) ||
      p.categorie.toLowerCase().contains(q) ||
      p.description.toLowerCase().contains(q)
    ).toList();
  }

  List<Product> getProduitsByCategorie(String categorie) {
    return _produits.where((p) => p.categorie == categorie).toList();
  }

  List<Product> getProduitsByFournisseur(int fournisseurId) {
    return _produits.where((p) => p.fournisseurId == fournisseurId).toList();
  }
}
