import 'package:flutter/material.dart';

/// Molécula: Tarjeta de descuentos por tipo
class DiscountsCard extends StatelessWidget {
  final Map<String, dynamic> descuentos;
  final double totalDescuentosPorTipo;
  final String Function(double) formatMonto;
  final String Function(double) formatPorcentaje;

  const DiscountsCard({
    super.key,
    required this.descuentos,
    required this.totalDescuentosPorTipo,
    required this.formatMonto,
    required this.formatPorcentaje,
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
                Icon(Icons.local_offer, color: theme.colorScheme.secondary),
                const SizedBox(width: 12),
                Text(
                  'Descuentos por Tipo',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            if (descuentos['paltos']['cantidad'] > 0)
              _DiscountRow(
                label: 'Paltos (${descuentos['paltos']['cantidad']})',
                porcentaje: descuentos['paltos']['porcentaje'],
                monto: descuentos['paltos']['monto'],
                formatMonto: formatMonto,
                formatPorcentaje: formatPorcentaje,
              ),
            if (descuentos['limones']['cantidad'] > 0)
              _DiscountRow(
                label: 'Limones (${descuentos['limones']['cantidad']})',
                porcentaje: descuentos['limones']['porcentaje'],
                monto: descuentos['limones']['monto'],
                formatMonto: formatMonto,
                formatPorcentaje: formatPorcentaje,
              ),
            if (descuentos['chirimoyos']['cantidad'] > 0)
              _DiscountRow(
                label: 'Chirimoyos (${descuentos['chirimoyos']['cantidad']})',
                porcentaje: descuentos['chirimoyos']['porcentaje'],
                monto: descuentos['chirimoyos']['monto'],
                formatMonto: formatMonto,
                formatPorcentaje: formatPorcentaje,
              ),
            const Divider(height: 16),
            _InfoRow(
              label: 'Total descuentos',
              value: formatMonto(totalDescuentosPorTipo),
              isBold: true,
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget auxiliar para mostrar una fila de descuento
class _DiscountRow extends StatelessWidget {
  final String label;
  final double porcentaje;
  final double monto;
  final String Function(double) formatMonto;
  final String Function(double) formatPorcentaje;

  const _DiscountRow({
    required this.label,
    required this.porcentaje,
    required this.monto,
    required this.formatMonto,
    required this.formatPorcentaje,
  });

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
          Text(
            '${formatPorcentaje(porcentaje)} = ${formatMonto(monto)}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.secondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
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
