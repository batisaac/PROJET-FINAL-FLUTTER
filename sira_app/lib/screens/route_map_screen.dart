import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../models/carrier.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class RouteMapScreen extends StatefulWidget {
  const RouteMapScreen({super.key});

  @override
  State<RouteMapScreen> createState() => _RouteMapScreenState();
}

class _RouteMapScreenState extends State<RouteMapScreen> {
  int? _selectedCarrierId;
  late final List<Carrier> _carriers;

  static const _cityCoords = <String, LatLng>{
    'Abidjan': LatLng(5.3600, -4.0200),
    'Accra': LatLng(5.6037, -0.1870),
    'Lomé': LatLng(6.1725, 1.2314),
    'Cotonou': LatLng(6.3703, 2.3912),
    'Lagos': LatLng(6.5244, 3.3792),
  };

  static const _cityCountry = <String, String>{
    'Abidjan': 'Côte d\'Ivoire',
    'Accra': 'Ghana',
    'Lomé': 'Togo',
    'Cotonou': 'Bénin',
    'Lagos': 'Nigeria',
  };

  static const _cityFlag = <String, String>{
    'Abidjan': '🇨🇮',
    'Accra': '🇬🇭',
    'Lomé': '🇹🇬',
    'Cotonou': '🇧🇯',
    'Lagos': '🇳🇬',
  };

  @override
  void initState() {
    super.initState();
    _carriers = ApiService().getCarriers();
    if (_carriers.isNotEmpty) {
      _selectedCarrierId = _carriers.first.id;
    }
  }

  List<LatLng> _routePoints(Carrier c) {
    final t = c.trajet;
    if (t == 'Abidjan intra-muros') {
      final center = _cityCoords['Abidjan']!;
      const offset = 0.025;
      return [
        LatLng(center.latitude - offset, center.longitude - offset),
        LatLng(center.latitude - offset, center.longitude + offset),
        LatLng(center.latitude + offset, center.longitude + offset),
        LatLng(center.latitude + offset, center.longitude - offset),
        LatLng(center.latitude - offset, center.longitude - offset),
      ];
    }
    final cities = t.split('→').map((s) => s.trim()).toList();
    return cities
        .map((city) => _cityCoords[city] ?? const LatLng(5.3600, -4.0200))
        .toList();
  }

  String _routeBadge(Carrier c) {
    final t = c.trajet;
    if (t == 'Abidjan intra-muros') {
      return '🇨🇮 Côte d\'Ivoire (Local)';
    }
    final cities = t.split('→').map((s) => s.trim()).toList();
    return cities
        .map((city) {
          final flag = _cityFlag[city] ?? '';
          final country = _cityCountry[city] ?? city;
          return '$flag $country';
        })
        .join(' → ');
  }

  List<String> _routeCities(Carrier c) {
    if (c.trajet == 'Abidjan intra-muros') return ['Abidjan'];
    return c.trajet.split('→').map((s) => s.trim()).toList();
  }

  @override
  Widget build(BuildContext context) {
    if (_carriers.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Carte des trajets')),
        body: const Center(child: Text('Aucun transporteur disponible')),
      );
    }

    final selected = _carriers.firstWhere(
      (c) => c.id == _selectedCarrierId,
      orElse: () => _carriers.first,
    );

    final allCities = <String>{};
    for (final c in _carriers) {
      allCities.addAll(_routeCities(c));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Carte des trajets')),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  options: MapOptions(
                    initialCenter: const LatLng(5.9, -0.3),
                    initialZoom: 5.5,
                    interactionOptions:
                        const InteractionOptions(flags: InteractiveFlag.all),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.sira.app',
                    ),
                    PolylineLayer(
                      polylines: _carriers.map((c) {
                        final isSelected = c.id == _selectedCarrierId;
                        return Polyline(
                          points: _routePoints(c),
                          color: isSelected
                              ? AppTheme.royalBlue
                              : Colors.grey.withOpacity(0.25),
                          strokeWidth: isSelected ? 4.0 : 2.0,
                        );
                      }).toList(),
                    ),
                    MarkerLayer(
                      markers: allCities.map((city) {
                        final point = _cityCoords[city]!;
                        return Marker(
                          point: point,
                          width: 70,
                          height: 56,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.location_on,
                                  color: AppTheme.royalBlue, size: 26),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(6),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.12),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                                child: Text(
                                  city,
                                  style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.shadow,
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.public,
                            size: 16, color: AppTheme.royalBlue),
                        const SizedBox(width: 6),
                        Text(
                          _routeBadge(selected),
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.shadow,
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Transporteurs en service',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary)),
                  const SizedBox(height: 12),
                  ..._carriers.map((c) => GestureDetector(
                        onTap: () =>
                            setState(() => _selectedCarrierId = c.id),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          margin: const EdgeInsets.only(bottom: 8),
                          decoration: BoxDecoration(
                            color: c.id == _selectedCarrierId
                                ? AppTheme.royalBlue.withOpacity(0.05)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: c.id == _selectedCarrierId
                                  ? AppTheme.royalBlue
                                  : Colors.grey.withOpacity(0.2),
                              width: c.id == _selectedCarrierId ? 1.5 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: c.statut == 'disponible'
                                      ? AppTheme.success
                                      : AppTheme.gold,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(c.nom,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13)),
                                    Text(
                                      c.trajet,
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: AppTheme.textSecondary),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: (c.statut == 'disponible'
                                          ? AppTheme.success
                                          : AppTheme.gold)
                                      .withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  c.statutLabel,
                                  style: TextStyle(
                                      fontSize: 10,
                                      color: c.statut == 'disponible'
                                          ? AppTheme.success
                                          : AppTheme.gold,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
