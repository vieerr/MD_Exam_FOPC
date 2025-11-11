import 'package:flutter/material.dart';
import '../ui/organisms/tree_result_card.dart';

/// Vista de resultados para el cálculo de árboles
/// Muestra el detalle completo de la compra con descuentos e IVA
class TreeResultView extends StatelessWidget {
  const TreeResultView({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtener los datos pasados como argumentos
    final resultado =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultado de la Compra'),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            tooltip: 'Volver al inicio',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: TreeResultCard(resultado: resultado),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: const Icon(Icons.edit),
        label: const Text('Nueva Compra'),
      ),
    );
  }
}
