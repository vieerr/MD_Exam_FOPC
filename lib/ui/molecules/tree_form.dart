import 'package:flutter/material.dart';
import '../atoms/custom_text_field.dart';

/// Molécula: Formulario de árboles
class TreeForm extends StatelessWidget {
  final TextEditingController paltosController;
  final TextEditingController limonesController;
  final TextEditingController chirimoyosController;

  const TreeForm({
    super.key,
    required this.paltosController,
    required this.limonesController,
    required this.chirimoyosController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ingrese la cantidad de árboles',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        CustomTextField(
          controller: paltosController,
          label: 'Paltos',
          hint: 'Cantidad de paltos',
          keyboardType: TextInputType.number,
          prefixIcon: Icons.eco,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: limonesController,
          label: 'Limones',
          hint: 'Cantidad de limones',
          keyboardType: TextInputType.number,
          prefixIcon: Icons.eco,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: chirimoyosController,
          label: 'Chirimoyos',
          hint: 'Cantidad de chirimoyos',
          keyboardType: TextInputType.number,
          prefixIcon: Icons.eco,
        ),
        const SizedBox(height: 12),
        _buildPriceInfo(context),
      ],
    );
  }

  Widget _buildPriceInfo(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                size: 20,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Text(
                'Precios unitarios:',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '• Paltos: \$1.20\n• Limones: \$1.00\n• Chirimoyos: \$0.98',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
