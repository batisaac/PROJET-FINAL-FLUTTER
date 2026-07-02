enum StatutEscrow {
  fondsBloques,
  fournisseurAExpedie,
  livraisonConfirmeeFondsLiberes;

  String get label {
    switch (this) {
      case StatutEscrow.fondsBloques:
        return 'Fonds bloqués';
      case StatutEscrow.fournisseurAExpedie:
        return 'Fournisseur a expédié';
      case StatutEscrow.livraisonConfirmeeFondsLiberes:
        return 'Livraison confirmée — Fonds libérés';
    }
  }

  int get stepIndex {
    switch (this) {
      case StatutEscrow.fondsBloques:
        return 0;
      case StatutEscrow.fournisseurAExpedie:
        return 1;
      case StatutEscrow.livraisonConfirmeeFondsLiberes:
        return 2;
    }
  }

  String get jsonValue {
    switch (this) {
      case StatutEscrow.fondsBloques:
        return 'fonds_bloques';
      case StatutEscrow.fournisseurAExpedie:
        return 'fournisseur_a_expedie';
      case StatutEscrow.livraisonConfirmeeFondsLiberes:
        return 'livraison_confirmee_fonds_liberes';
    }
  }

  static StatutEscrow fromJson(String value) {
    switch (value) {
      case 'fonds_bloques':
        return StatutEscrow.fondsBloques;
      case 'fournisseur_a_expedie':
        return StatutEscrow.fournisseurAExpedie;
      case 'livraison_confirmee_fonds_liberes':
        return StatutEscrow.livraisonConfirmeeFondsLiberes;
      default:
        return StatutEscrow.fondsBloques;
    }
  }
}

class Order {
  final String id;
  final String client;
  final DateTime date;
  final String statut;
  final double total;
  final List<OrderItem> articles;
  final String adresseLivraison;
  final int transporteurId;
  final String? noteLivraison;
  final StatutEscrow statutEscrow;

  Order({
    required this.id,
    required this.client,
    required this.date,
    required this.statut,
    required this.total,
    required this.articles,
    required this.adresseLivraison,
    required this.transporteurId,
    this.noteLivraison,
    required this.statutEscrow,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      client: json['client'] as String,
      date: DateTime.parse(json['date'] as String),
      statut: json['statut'] as String,
      total: (json['total'] as num).toDouble(),
      articles: (json['articles'] as List)
          .map((a) => OrderItem.fromJson(a as Map<String, dynamic>))
          .toList(),
      adresseLivraison: json['adresse_livraison'] as String,
      transporteurId: json['transporteur_id'] as int,
      noteLivraison: json['note_livraison'] as String?,
      statutEscrow: StatutEscrow.fromJson(json['statut_escrow'] as String? ?? 'fonds_bloques'),
    );
  }

  String get statutLabel {
    switch (statut) {
      case 'livrée': return 'Livrée';
      case 'en_cours': return 'En cours';
      case 'preparation': return 'En préparation';
      default: return statut;
    }
  }

  bool get isLivree => statut == 'livrée';
  bool get isEnCours => statut == 'en_cours';
}

class OrderItem {
  final int produitId;
  final String nom;
  final double quantite;
  final double prixUnitaire;

  OrderItem({
    required this.produitId,
    required this.nom,
    required this.quantite,
    required this.prixUnitaire,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      produitId: json['produit_id'] as int,
      nom: json['nom'] as String,
      quantite: (json['quantite'] as num).toDouble(),
      prixUnitaire: (json['prix_unitaire'] as num).toDouble(),
    );
  }

  double get total => quantite * prixUnitaire;
}
