import 'package:flutter/material.dart';

/// Molécula: Tarjeta de resumen de compra
class SummaryCard extends StatelessWidget {
  final int totalArboles;
  final double subtotalGeneral;
  final String Function(double) formatMonto;

  const SummaryCard({
    super.key,
    required this.totalArboles,
    required this.subtotalGeneral,
    required this.formatMonto,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.shopping_cart, color: theme.colorScheme.primary),
                const SizedBox(width: 12),
                Text(
                  'Resumen de Compra',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            _InfoRow(label: 'Total de árboles', value: '$totalArboles'),
            const SizedBox(height: 8),
            _InfoRow(
              label: 'Subtotal sin descuentos',
              value: formatMonto(subtotalGeneral),
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget auxiliar para mostrar una fila de información
class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
          const SizedBox(width: 8),
          Text(value, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
