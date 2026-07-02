class Carrier {
  final int id;
  final String nom;
  final String email;
  final String telephone;
  final String vehicule;
  final int capacite;
  final String zoneCouverture;
  final String trajet;
  final double note;
  final String statut;
  final Map<String, double> position;

  Carrier({
    required this.id,
    required this.nom,
    required this.email,
    required this.telephone,
    required this.vehicule,
    required this.capacite,
    required this.zoneCouverture,
    required this.trajet,
    required this.note,
    required this.statut,
    required this.position,
  });

  factory Carrier.fromJson(Map<String, dynamic> json) {
    return Carrier(
      id: json['id'] as int,
      nom: json['nom'] as String,
      email: json['email'] as String? ?? '',
      telephone: json['telephone'] as String? ?? '',
      vehicule: json['vehicule'] as String? ?? '',
      capacite: json['capacite'] as int? ?? 0,
      zoneCouverture: json['zone_couverture'] as String? ?? '',
      trajet: json['trajet'] as String? ?? '',
      note: (json['note'] as num?)?.toDouble() ?? 0.0,
      statut: json['statut'] as String? ?? '',
      position: Map<String, double>.from(json['position'] as Map),
    );
  }

  String get statutLabel {
    switch (statut) {
      case 'disponible': return 'Disponible';
      case 'en_route': return 'En route';
      case 'livraison': return 'En livraison';
      default: return statut;
    }
  }
}
