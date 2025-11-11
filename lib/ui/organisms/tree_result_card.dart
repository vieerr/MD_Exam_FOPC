import 'package:flutter/material.dart';
import '../molecules/summary_card.dart';
import '../molecules/discounts_card.dart';
import '../molecules/additional_discount_card.dart';
import '../molecules/total_card.dart';

/// Organismo: Tarjeta de resultado detallado para árboles
/// Organiza y muestra todas las tarjetas de información de la compra de manera modular
class TreeResultCard extends StatelessWidget {
  final Map<String, dynamic> resultado;

  const TreeResultCard({super.key, required this.resultado});

  String _formatMonto(double monto) {
    return '\$${monto.toStringAsFixed(2)}';
  }

  String _formatPorcentaje(double porcentaje) {
    return '${(porcentaje * 100).toStringAsFixed(1)}%';
  }

  @override
  Widget build(BuildContext context) {
    final descuentos = resultado['descuentos'] as Map<String, dynamic>;
    final descuentoAdicional =
        resultado['descuentoAdicional'] as Map<String, dynamic>;
    final iva = resultado['iva'] as Map<String, dynamic>;

    return SingleChildScrollView(
      child: Column(
        children: [
          // Resumen general
          SummaryCard(
            totalArboles: resultado['totalArboles'],
            subtotalGeneral: resultado['subtotalGeneral'],
            formatMonto: _formatMonto,
          ),
          const SizedBox(height: 16),

          // Descuentos por tipo
          if (resultado['totalDescuentosPorTipo'] > 0) ...[
            DiscountsCard(
              descuentos: descuentos,
              totalDescuentosPorTipo: resultado['totalDescuentosPorTipo'],
              formatMonto: _formatMonto,
              formatPorcentaje: _formatPorcentaje,
            ),
            const SizedBox(height: 16),
          ],

          // Descuento adicional
          if (descuentoAdicional['aplicado'] == true) ...[
            AdditionalDiscountCard(
              porcentaje: descuentoAdicional['porcentaje'],
              monto: descuentoAdicional['monto'],
              formatMonto: _formatMonto,
              formatPorcentaje: _formatPorcentaje,
            ),
            const SizedBox(height: 16),
          ],

          // Total final
          TotalCard(
            totalAntesIVA: resultado['totalAntesIVA'],
            ivaPorcentaje: iva['porcentaje'],
            ivaMonto: iva['monto'],
            totalFinal: resultado['totalFinal'],
            formatMonto: _formatMonto,
            formatPorcentaje: _formatPorcentaje,
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
