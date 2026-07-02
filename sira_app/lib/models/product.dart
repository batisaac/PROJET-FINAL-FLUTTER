class Product {
  final int id;
  final String nom;
  final String categorie;
  final double prix;
  final String unite;
  final String image;
  final double note;
  final String description;
  final int fournisseurId;
  final int stock;
  final String origine;
  final bool bio;

  Product({
    required this.id,
    required this.nom,
    required this.categorie,
    required this.prix,
    required this.unite,
    required this.image,
    required this.note,
    required this.description,
    required this.fournisseurId,
    required this.stock,
    required this.origine,
    required this.bio,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      nom: json['nom'] as String,
      categorie: json['categorie'] as String,
      prix: (json['prix'] as num).toDouble(),
      unite: json['unite'] as String,
      image: json['image'] as String? ?? '',
      note: (json['note'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] as String? ?? '',
      fournisseurId: json['fournisseur_id'] as int? ?? 0,
      stock: json['stock'] as int? ?? 0,
      origine: json['origine'] as String? ?? '',
      bio: json['bio'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'nom': nom,
    'categorie': categorie,
    'prix': prix,
    'unite': unite,
    'image': image,
    'note': note,
    'description': description,
    'fournisseur_id': fournisseurId,
    'stock': stock,
    'origine': origine,
    'bio': bio,
  };
}
