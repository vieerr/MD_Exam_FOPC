import 'package:flutter/material.dart';

/// Molécula: Tarjeta de descuento adicional
class AdditionalDiscountCard extends StatelessWidget {
  final double porcentaje;
  final double monto;
  final String Function(double) formatMonto;
  final String Function(double) formatPorcentaje;

  const AdditionalDiscountCard({
    super.key,
    required this.porcentaje,
    required this.monto,
    required this.formatMonto,
    required this.formatPorcentaje,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: theme.colorScheme.secondary.withValues(alpha: 0.1),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.stars, color: theme.colorScheme.secondary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '¡Descuento Especial!',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.secondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Por compra mayor a 1000 árboles',
              style: theme.textTheme.bodyMedium,
            ),
            const Divider(height: 24),
            _InfoRow(
              label: 'Descuento adicional ${formatPorcentaje(porcentaje)}',
              value: formatMonto(monto),
              isBold: true,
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
  final bool isBold;

  const _InfoRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
