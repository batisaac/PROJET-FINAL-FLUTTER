class Subscription {
  final int id;
  final String nom;
  final double prix;
  final String duree;
  final String description;
  final List<String> avantages;
  final int popularite;

  Subscription({
    required this.id,
    required this.nom,
    required this.prix,
    required this.duree,
    required this.description,
    required this.avantages,
    required this.popularite,
  });

  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      id: json['id'] as int,
      nom: json['nom'] as String,
      prix: (json['prix'] as num).toDouble(),
      duree: json['duree'] as String,
      description: json['description'] as String? ?? '',
      avantages: (json['avantages'] as List).cast<String>(),
      popularite: json['popularite'] as int? ?? 0,
    );
  }
}
