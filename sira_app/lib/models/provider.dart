class Provider {
  final int id;
  final String nom;
  final String categorie;
  final String email;
  final String telephone;
  final String adresse;
  final double note;
  final int produitsCount;
  final String image;
  final String description;
  final String statut;

  Provider({
    required this.id,
    required this.nom,
    required this.categorie,
    required this.email,
    required this.telephone,
    required this.adresse,
    required this.note,
    required this.produitsCount,
    required this.image,
    required this.description,
    required this.statut,
  });

  factory Provider.fromJson(Map<String, dynamic> json) {
    return Provider(
      id: json['id'] as int,
      nom: json['nom'] as String,
      categorie: json['categorie'] as String,
      email: json['email'] as String? ?? '',
      telephone: json['telephone'] as String? ?? '',
      adresse: json['adresse'] as String? ?? '',
      note: (json['note'] as num?)?.toDouble() ?? 0.0,
      produitsCount: json['produits_count'] as int? ?? 0,
      image: json['image'] as String? ?? '',
      description: json['description'] as String? ?? '',
      statut: json['statut'] as String? ?? 'actif',
    );
  }

  bool get isActif => statut == 'actif';
}
