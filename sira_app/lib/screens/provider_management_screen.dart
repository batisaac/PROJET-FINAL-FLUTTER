import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class ProviderManagementScreen extends StatelessWidget {
  final int? providerId;
  const ProviderManagementScreen({super.key, this.providerId});

  @override
  Widget build(BuildContext context) {
    final api = ApiService();
    final allProviders = api.getProviders();
    final providers = providerId != null
        ? allProviders.where((p) => p.id == providerId).toList()
        : allProviders;

    return Scaffold(
      appBar: AppBar(title: Text(providerId != null ? 'Mon profil fournisseur' : 'Gestion fournisseurs')),
      body: providers.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.store_outlined, size: 64, color: AppTheme.textLight),
                const SizedBox(height: 16),
                const Text('Aucune donnée disponible', style: TextStyle(fontSize: 16, color: AppTheme.textSecondary)),
              ],
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(16),
        itemCount: providers.length,
        itemBuilder: (context, index) {
          final provider = providers[index];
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
                        width: 56, height: 56,
                        decoration: BoxDecoration(
                          color: AppTheme.royalBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Text(provider.nom.substring(0, 2).toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.royalBlue, fontSize: 18)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(provider.nom, style: const TextStyle(fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                            const SizedBox(height: 4),
                            Text(provider.categorie, style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: provider.isActif ? AppTheme.success.withOpacity(0.15) : AppTheme.error.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          provider.isActif ? 'Actif' : 'Inactif',
                          style: TextStyle(fontSize: 11, color: provider.isActif ? AppTheme.success : AppTheme.error, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _InfoChip(icon: Icons.star, label: '${provider.note}'),
                      const SizedBox(width: 12),
                      _InfoChip(icon: Icons.inventory_2, label: '${provider.produitsCount} produits'),
                      const SizedBox(width: 12),
                      _InfoChip(icon: Icons.phone, label: provider.telephone),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, size: 14, color: AppTheme.textSecondary),
                      const SizedBox(width: 4),
                      Expanded(child: Text(provider.adresse, style: TextStyle(fontSize: 12, color: AppTheme.textSecondary))),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {},
                      child: const Text('Voir les détails'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppTheme.textSecondary),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
        ],
      ),
    );
  }
}
