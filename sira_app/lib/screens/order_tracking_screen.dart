import 'dart:async';
import 'package:flutter/material.dart';
import '../models/order.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class OrderTrackingScreen extends StatefulWidget {
  final String? orderId;
  const OrderTrackingScreen({super.key, this.orderId});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> with SingleTickerProviderStateMixin {
  final ApiService _api = ApiService();
  late StatutEscrow _statutEscrow;
  Order? _order;
  int _currentStep = 1;
  late AnimationController _pulseController;

  final List<_TrackingStep> _steps = [
    _TrackingStep('Commande confirmée', '12:30', true),
    _TrackingStep('En préparation', '12:35', true),
    _TrackingStep('Prise en charge livreur', '12:50', false),
    _TrackingStep('En cours de livraison', '-', false),
    _TrackingStep('Livrée', '-', false),
  ];

  @override
  void initState() {
    super.initState();
    final orderId = widget.orderId;
    if (orderId != null) {
      _order = _api.getOrder(orderId);
    }
    _statutEscrow = _order?.statutEscrow ?? StatutEscrow.fondsBloques;
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _pulseController.repeat(reverse: true);
    _simulateProgress();
  }

  void _simulateProgress() {
    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_currentStep < 4) {
        setState(() {
          _currentStep++;
          _steps[_currentStep].isCompleted = true;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _confirmerReception() {
    setState(() {
      _statutEscrow = StatutEscrow.livraisonConfirmeeFondsLiberes;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Text('Fonds libérés au fournisseur ✓'),
          ],
        ),
        backgroundColor: AppTheme.success,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final escrowIndex = _statutEscrow.stepIndex;

    final escrowSteps = [
      _EscrowStepData(icon: Icons.lock_outline, label: 'Paiement sécurisé', sublabel: 'Fonds bloqués en attendant la livraison'),
      _EscrowStepData(icon: Icons.local_shipping, label: 'Fournisseur a expédié', sublabel: 'La commande est en transit'),
      _EscrowStepData(icon: Icons.check_circle_outline, label: 'Livraison confirmée', sublabel: 'Fonds libérés au fournisseur'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Suivi de livraison')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48, height: 48,
                        decoration: BoxDecoration(
                          color: AppTheme.royalBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: AnimatedBuilder(
                          animation: _pulseController,
                          builder: (_, child) => Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.royalBlue.withOpacity(0.3 * _pulseController.value),
                                  blurRadius: 10 * _pulseController.value,
                                ),
                              ],
                            ),
                            child: child,
                          ),
                          child: const Icon(Icons.local_shipping, color: AppTheme.royalBlue, size: 24),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(_order?.id ?? 'CMD-2024-00${DateTime.now().millisecond % 100}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
                            const SizedBox(height: 4),
                            Text(_statutEscrow.label, style: TextStyle(fontSize: 13, color: AppTheme.royalBlue, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.royalBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text('30 min', style: TextStyle(fontSize: 12, color: AppTheme.royalBlue, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: AppTheme.royalBlue, size: 20),
                      const SizedBox(width: 8),
                      Text('Adresse de livraison', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(_order?.adresseLivraison ?? '15 Rue de Rivoli, 75004 Paris', style: const TextStyle(fontWeight: FontWeight.w500, color: AppTheme.textPrimary)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32, height: 32,
                        decoration: BoxDecoration(
                          color: AppTheme.royalBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.security, color: AppTheme.royalBlue, size: 18),
                      ),
                      const SizedBox(width: 10),
                      const Text('Paiement sécurisé (Escrow)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  ...List.generate(escrowSteps.length, (index) {
                    final step = escrowSteps[index];
                    final isActive = index <= escrowIndex;
                    final isLast = index == escrowSteps.length - 1;
                    return IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              Container(
                                width: 36, height: 36,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isActive ? AppTheme.royalBlue : AppTheme.border,
                                ),
                                child: Icon(
                                  step.icon,
                                  size: 18,
                                  color: isActive ? Colors.white : AppTheme.textLight,
                                ),
                              ),
                              if (!isLast)
                                Expanded(
                                  child: Container(
                                    width: 2,
                                    color: index < escrowIndex ? AppTheme.royalBlue : AppTheme.border,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(width: 14),
                          Padding(
                            padding: EdgeInsets.only(bottom: isLast ? 0 : 28),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(step.label, style: TextStyle(fontWeight: FontWeight.w600, color: isActive ? AppTheme.textPrimary : AppTheme.textLight, fontSize: 14)),
                                const SizedBox(height: 2),
                                Text(step.sublabel, style: TextStyle(fontSize: 12, color: isActive ? AppTheme.textSecondary : AppTheme.textLight)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  if (_statutEscrow == StatutEscrow.fournisseurAExpedie) ...[
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _confirmerReception,
                        icon: const Icon(Icons.check_circle_outline, size: 20),
                        label: const Text('Confirmer la réception'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.gold,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Suivi de la commande', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                  const SizedBox(height: 20),
                  ...List.generate(_steps.length, (index) {
                    final step = _steps[index];
                    final isActive = index <= _currentStep;
                    final isLast = index == _steps.length - 1;
                    return IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              Container(
                                width: 24, height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isActive ? AppTheme.royalBlue : AppTheme.border,
                                ),
                                child: Center(
                                  child: isActive
                                      ? (index == _currentStep
                                          ? AnimatedBuilder(
                                              animation: _pulseController,
                                              builder: (_, child) => Container(
                                                width: 12, height: 12,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.white,
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: AppTheme.royalBlue.withOpacity(0.3 * _pulseController.value),
                                                      blurRadius: 6,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            )
                                          : const Icon(Icons.check, size: 14, color: Colors.white))
                                      : const SizedBox(),
                                ),
                              ),
                              if (!isLast)
                                Expanded(
                                  child: Container(
                                    width: 2,
                                    color: index < _currentStep ? AppTheme.royalBlue : AppTheme.border,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(width: 12),
                          Padding(
                            padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(step.label, style: TextStyle(fontWeight: FontWeight.w500, color: isActive ? AppTheme.textPrimary : AppTheme.textLight)),
                                const SizedBox(height: 2),
                                Text(step.time, style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrackingStep {
  final String label;
  final String time;
  bool isCompleted;
  _TrackingStep(this.label, this.time, this.isCompleted);
}

class _EscrowStepData {
  final IconData icon;
  final String label;
  final String sublabel;
  const _EscrowStepData({required this.icon, required this.label, required this.sublabel});
}
