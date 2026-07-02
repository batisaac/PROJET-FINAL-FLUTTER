import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class SubscriptionManagementScreen extends StatefulWidget {
  const SubscriptionManagementScreen({super.key});

  @override
  State<SubscriptionManagementScreen> createState() => _SubscriptionManagementScreenState();
}

class _SubscriptionManagementScreenState extends State<SubscriptionManagementScreen> {
  final ApiService _api = ApiService();
  int? _selectedId;

  @override
  Widget build(BuildContext context) {
    final subscriptions = _api.getSubscriptions();

    return Scaffold(
      appBar: AppBar(title: const Text('Abonnements')),
      body: subscriptions.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.card_membership_outlined, size: 64, color: AppTheme.textLight),
                const SizedBox(height: 16),
                const Text('Aucune donnée disponible', style: TextStyle(fontSize: 16, color: AppTheme.textSecondary)),
              ],
            ),
          )
        : ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Choisissez votre formule', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
              const SizedBox(height: 8),
              Text('Profitez d\'avantages exclusifs avec nos abonnements', style: TextStyle(fontSize: 14, color: AppTheme.textSecondary)),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.gold.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.gold.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.percent, color: AppTheme.gold, size: 22),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Commission fournisseur',
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.textPrimary)),
                          const SizedBox(height: 2),
                          Text(
                              '3% par vente — prélevé automatiquement sur chaque transaction',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.textSecondary)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ...subscriptions.map((sub) => GestureDetector(
            onTap: () => setState(() => _selectedId = sub.id),
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _selectedId == sub.id ? AppTheme.royalBlue : AppTheme.border,
                  width: _selectedId == sub.id ? 2 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: _selectedId == sub.id ? AppTheme.royalBlue.withOpacity(0.1) : AppTheme.shadow,
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(sub.nom, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.gold.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('${sub.prix.toStringAsFixed(0)} FCFA/${sub.duree == "1 an" ? "an" : "mois"}', style: const TextStyle(fontSize: 12, color: AppTheme.gold, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(sub.description, style: TextStyle(fontSize: 13, color: AppTheme.textSecondary)),
                  const SizedBox(height: 16),
                  ...sub.avantages.map((av) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Container(
                          width: 22, height: 22,
                          decoration: BoxDecoration(
                            color: AppTheme.success.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.check, size: 14, color: AppTheme.success),
                        ),
                        const SizedBox(width: 10),
                        Text(av, style: TextStyle(fontSize: 13, color: AppTheme.textSecondary)),
                      ],
                    ),
                  )),
                  if (_selectedId == sub.id) ...[
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Abonnement "${sub.nom}" activé !'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.gold,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: Text('Souscrire à ${sub.prix.toStringAsFixed(0)} FCFA/${sub.duree == "1 an" ? "an" : "mois"}'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          )),
            ],
          ),
    );
  }
}
