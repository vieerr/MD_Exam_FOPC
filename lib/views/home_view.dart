import 'package:flutter/material.dart';
import '../config/routes.dart';
import '../ui/atoms/option_card.dart';

/// Vista principal de la aplicación
/// Calculadora de árboles
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora de Árboles')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                'Examen Paspuel P1',
                style: Theme.of(
                  context,
                ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Calcula el precio total de tu compra de árboles con descuentos e IVA',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).textTheme.bodySmall?.color,
                ),
              ),
              const SizedBox(height: 40),
              Center(
                child: OptionCard(
                  title: 'Calculadora de Árboles',
                  description: 'Calcula precios, descuentos e IVA',
                  icon: Icons.park,
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.treeCalculator);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
