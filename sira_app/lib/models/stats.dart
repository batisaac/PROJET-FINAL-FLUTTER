class Stats {
  final OrderStats commandes;
  final RevenueStats revenus;
  final ProductStats produits;
  final ClientStats clients;
  final CarrierStats transporteurs;
  final SubscriptionStats abonnements;
  final List<MonthlyEvolution> evolutionMensuelle;

  Stats({
    required this.commandes,
    required this.revenus,
    required this.produits,
    required this.clients,
    required this.transporteurs,
    required this.abonnements,
    required this.evolutionMensuelle,
  });

  factory Stats.fromJson(Map<String, dynamic> json) {
    return Stats(
      commandes: OrderStats.fromJson(json['commandes'] as Map<String, dynamic>),
      revenus: RevenueStats.fromJson(json['revenus'] as Map<String, dynamic>),
      produits: ProductStats.fromJson(json['produits'] as Map<String, dynamic>),
      clients: ClientStats.fromJson(json['clients'] as Map<String, dynamic>),
      transporteurs: CarrierStats.fromJson(json['transporteurs'] as Map<String, dynamic>),
      abonnements: SubscriptionStats.fromJson(json['abonnements'] as Map<String, dynamic>),
      evolutionMensuelle: (json['evolution_mensuelle'] as List)
          .map((e) => MonthlyEvolution.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class OrderStats {
  final int total;
  final int aujourdHui;
  final int enAttente;
  final int enCours;
  final int livrees;
  final double evolution;

  OrderStats({required this.total, required this.aujourdHui, required this.enAttente, required this.enCours, required this.livrees, required this.evolution});

  factory OrderStats.fromJson(Map<String, dynamic> json) => OrderStats(
    total: json['total'] as int,
    aujourdHui: json['aujourd_hui'] as int,
    enAttente: json['en_attente'] as int,
    enCours: json['en_cours'] as int,
    livrees: json['livrees'] as int,
    evolution: (json['evolution'] as num).toDouble(),
  );
}

class RevenueStats {
  final double total;
  final double aujourdHui;
  final double ceMois;
  final double evolution;

  RevenueStats({required this.total, required this.aujourdHui, required this.ceMois, required this.evolution});

  factory RevenueStats.fromJson(Map<String, dynamic> json) => RevenueStats(
    total: (json['total'] as num).toDouble(),
    aujourdHui: (json['aujourd_hui'] as num).toDouble(),
    ceMois: (json['ce_mois'] as num).toDouble(),
    evolution: (json['evolution'] as num).toDouble(),
  );
}

class ProductStats {
  final int total;
  final int enRupture;
  final List<BestSeller> plusVendus;

  ProductStats({required this.total, required this.enRupture, required this.plusVendus});

  factory ProductStats.fromJson(Map<String, dynamic> json) => ProductStats(
    total: json['total'] as int,
    enRupture: json['en_rupture'] as int,
    plusVendus: (json['plus_vendus'] as List).map((e) => BestSeller.fromJson(e as Map<String, dynamic>)).toList(),
  );
}

class BestSeller {
  final int id;
  final String nom;
  final int ventes;

  BestSeller({required this.id, required this.nom, required this.ventes});

  factory BestSeller.fromJson(Map<String, dynamic> json) => BestSeller(
    id: json['id'] as int,
    nom: json['nom'] as String,
    ventes: json['ventes'] as int,
  );
}

class ClientStats {
  final int total;
  final int nouveauxCeMois;
  final int actifs;

  ClientStats({required this.total, required this.nouveauxCeMois, required this.actifs});

  factory ClientStats.fromJson(Map<String, dynamic> json) => ClientStats(
    total: json['total'] as int,
    nouveauxCeMois: json['nouveaux_ce_mois'] as int,
    actifs: json['actifs'] as int,
  );
}

class CarrierStats {
  final int total;
  final int disponibles;
  final int enLivraison;

  CarrierStats({required this.total, required this.disponibles, required this.enLivraison});

  factory CarrierStats.fromJson(Map<String, dynamic> json) => CarrierStats(
    total: json['total'] as int,
    disponibles: json['disponibles'] as int,
    enLivraison: json['en_livraison'] as int,
  );
}

class SubscriptionStats {
  final int totalActifs;
  final int nouveauxCeMois;
  final double tauxReabonnement;

  SubscriptionStats({required this.totalActifs, required this.nouveauxCeMois, required this.tauxReabonnement});

  factory SubscriptionStats.fromJson(Map<String, dynamic> json) => SubscriptionStats(
    totalActifs: json['total_actifs'] as int,
    nouveauxCeMois: json['nouveaux_ce_mois'] as int,
    tauxReabonnement: (json['taux_reabonnement'] as num).toDouble(),
  );
}

class MonthlyEvolution {
  final String mois;
  final int commandes;
  final double revenus;

  MonthlyEvolution({required this.mois, required this.commandes, required this.revenus});

  factory MonthlyEvolution.fromJson(Map<String, dynamic> json) => MonthlyEvolution(
    mois: json['mois'] as String,
    commandes: json['commandes'] as int,
    revenus: (json['revenus'] as num).toDouble(),
  );
}
