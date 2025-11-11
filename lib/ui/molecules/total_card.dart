import 'package:flutter/material.dart';

/// Molécula: Tarjeta de total a pagar
class TotalCard extends StatelessWidget {
  final double totalAntesIVA;
  final double ivaPorcentaje;
  final double ivaMonto;
  final double totalFinal;
  final String Function(double) formatMonto;
  final String Function(double) formatPorcentaje;

  const TotalCard({
    super.key,
    required this.totalAntesIVA,
    required this.ivaPorcentaje,
    required this.ivaMonto,
    required this.totalFinal,
    required this.formatMonto,
    required this.formatPorcentaje,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: theme.colorScheme.primary.withValues(alpha: 0.1),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.receipt_long, color: theme.colorScheme.primary),
                const SizedBox(width: 12),
                Text(
                  'Total a Pagar',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            _InfoRow(
              label: 'Subtotal con descuentos',
              value: formatMonto(totalAntesIVA),
            ),
            const SizedBox(height: 8),
            _InfoRow(
              label: 'IVA ${formatPorcentaje(ivaPorcentaje)}',
              value: formatMonto(ivaMonto),
            ),
            const Divider(height: 16),
            _InfoRow(
              label: 'TOTAL FINAL',
              value: formatMonto(totalFinal),
              isBold: true,
              isLarge: true,
              color: theme.colorScheme.primary,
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
  final bool isLarge;
  final Color? color;

  const _InfoRow({
    required this.label,
    required this.value,
    this.isBold = false,
    this.isLarge = false,
    this.color,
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
              style: isLarge
                  ? theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: color,
                    )
                  : theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                    ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            value,
            style: isLarge
                ? theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  )
                : theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                    color: color,
                  ),
          ),
        ],
      ),
    );
  }
}
