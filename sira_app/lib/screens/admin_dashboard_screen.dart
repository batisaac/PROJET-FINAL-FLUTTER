import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/skeleton_loader.dart';

List<double> _sparklineData(double currentValue) {
  final s = currentValue % 11;
  final coefs = [0.68, 0.72, 0.78, 0.75, 0.85, 0.92, 1.0];
  return List.generate(7, (i) {
    final wiggle = (s * (i + 1)) % 5 * 0.012;
    return currentValue * (coefs[i] + wiggle);
  });
}

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final ApiService _api = ApiService();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final stats = _api.getStats();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() => _isLoading = true);
              Future.delayed(const Duration(milliseconds: 800), () {
                if (mounted) setState(() => _isLoading = false);
              });
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() => _isLoading = true);
          await Future.delayed(const Duration(milliseconds: 800));
          if (mounted) setState(() => _isLoading = false);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (_isLoading) ...[
              Row(
                children: [
                  const Expanded(child: StatCardSkeleton()),
                  const SizedBox(width: 12),
                  const Expanded(child: StatCardSkeleton()),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Expanded(child: StatCardSkeleton()),
                  const SizedBox(width: 12),
                  const Expanded(child: StatCardSkeleton()),
                ],
              ),
            ] else if (stats != null) ...[
              Row(
                children: [
                  Expanded(child: _StatCard(
                    icon: Icons.receipt_long,
                    label: 'Commandes',
                    value: '${stats.commandes.aujourdHui}',
                    subValue: '+${stats.commandes.evolution}%',
                    color: AppTheme.royalBlue,
                    sparklineData: _sparklineData(stats.commandes.aujourdHui.toDouble()),
                    sparklineColor: AppTheme.royalBlue,
                  )),
                  const SizedBox(width: 12),
                  Expanded(child: _StatCard(
                    icon: Icons.monetization_on,
                    label: 'Revenus',
                    value: '${(stats.revenus.aujourdHui / 1000).toStringAsFixed(0)}k',
                    subValue: '+${stats.revenus.evolution}%',
                    color: AppTheme.gold,
                    sparklineData: _sparklineData(stats.revenus.aujourdHui.toDouble()),
                    sparklineColor: AppTheme.gold,
                  )),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _StatCard(
                    icon: Icons.people,
                    label: 'Clients',
                    value: '${stats.clients.total}',
                    subValue: '+${stats.clients.nouveauxCeMois} ce mois',
                    color: AppTheme.gold,
                  )),
                  const SizedBox(height: 12),
                  Expanded(child: _StatCard(
                    icon: Icons.inventory_2,
                    label: 'Produits',
                    value: '${stats.produits.total}',
                    subValue: '${stats.produits.enRupture} en rupture',
                    color: AppTheme.error,
                  )),
                ],
              ),
            ],
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Évolution mensuelle', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                    const SizedBox(height: 16),
                    _isLoading
                        ? const ChartSkeleton()
                        : SizedBox(
                            height: 200,
                            child: stats != null
                                ? Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: stats.evolutionMensuelle.map((e) {
                                      final maxCommandes = stats.evolutionMensuelle.fold<int>(0, (max, item) => item.commandes > max ? item.commandes : max);
                                      final height = (e.commandes / maxCommandes) * 160;
                                      return Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              Container(
                                                height: height,
                                                decoration: BoxDecoration(
                                                  gradient: const LinearGradient(
                                                    begin: Alignment.bottomCenter,
                                                    end: Alignment.topCenter,
                                                    colors: [AppTheme.royalBlue, AppTheme.royalBlueLight],
                                                  ),
                                                  borderRadius: BorderRadius.circular(6),
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              Text(e.mois, style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary)),
                                            ],
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  )
                                : const SizedBox(),
                          ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Produits les plus vendus', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
            const SizedBox(height: 12),
            if (_isLoading)
              ...List.generate(3, (_) => const ListTileSkeleton())
            else if (stats != null && stats.produits.plusVendus.isEmpty)
              _EmptyPlaceholder()
            else if (stats != null)
              ...stats.produits.plusVendus.map((p) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(color: AppTheme.royalBlue.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                    child: Center(child: Text('${p.id}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.royalBlue))),
                  ),
                  title: Text(p.nom, style: const TextStyle(fontWeight: FontWeight.w500, color: AppTheme.textPrimary)),
                  trailing: Text('${p.ventes} ventes', style: TextStyle(color: AppTheme.royalBlue, fontWeight: FontWeight.w600)),
                ),
              )),
            const SizedBox(height: 20),
            Text('Dernières commandes', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
            const SizedBox(height: 12),
            if (_isLoading)
              ...List.generate(3, (_) => const ListTileSkeleton())
            else if (_api.getOrders().isEmpty)
              _EmptyPlaceholder()
            else
              ..._api.getOrders().take(3).map((o) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(o.id, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                  subtitle: Text('${o.client} · ${o.total.toStringAsFixed(0)} FCFA', style: TextStyle(fontSize: 12)),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: o.isLivree ? AppTheme.success.withOpacity(0.15) : AppTheme.gold.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(o.statutLabel, style: TextStyle(fontSize: 11, color: o.isLivree ? AppTheme.success : AppTheme.gold, fontWeight: FontWeight.w600)),
                  ),
                ),
              )),
          ],
        ),
      ),
    );
  }
}

class _EmptyPlaceholder extends StatelessWidget {
  const _EmptyPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Text(
            'Aucune donnée disponible',
            style: TextStyle(fontSize: 14, color: AppTheme.textSecondary),
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String subValue;
  final Color color;
  final List<double>? sparklineData;
  final Color? sparklineColor;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.subValue,
    required this.color,
    this.sparklineData,
    this.sparklineColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 12),
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
            Text(subValue, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w500)),
            if (sparklineData != null && sparklineColor != null) ...[
              const SizedBox(height: 12),
              SizedBox(height: 40, child: _Sparkline(data: sparklineData!, color: sparklineColor!)),
            ],
          ],
        ),
      ),
    );
  }
}

class _Sparkline extends StatelessWidget {
  final List<double> data;
  final Color color;

  const _Sparkline({required this.data, required this.color});

  @override
  Widget build(BuildContext context) {
    final spots = data.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList();

    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineTouchData: const LineTouchData(enabled: false),
        minX: 0,
        maxX: (data.length - 1).toDouble(),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            preventCurveOverShooting: true,
            color: color,
            barWidth: 2,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: color.withValues(alpha: 0.15),
            ),
          ),
        ],
      ),
    );
  }
}
