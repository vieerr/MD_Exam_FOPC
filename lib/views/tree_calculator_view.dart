import 'package:flutter/material.dart';
import '../controllers/tree_controller.dart';
import '../ui/molecules/tree_form.dart';
import '../ui/atoms/primary_button.dart';
import '../config/routes.dart';

/// Vista de la calculadora de árboles
/// Permite ingresar cantidades y calcular el total con descuentos e IVA
class TreeCalculatorView extends StatefulWidget {
  const TreeCalculatorView({super.key});

  @override
  State<TreeCalculatorView> createState() => _TreeCalculatorViewState();
}

class _TreeCalculatorViewState extends State<TreeCalculatorView> {
  final _paltosController = TextEditingController();
  final _limonesController = TextEditingController();
  final _chirimoyosController = TextEditingController();
  final _controller = TreeController();

  @override
  void dispose() {
    _paltosController.dispose();
    _limonesController.dispose();
    _chirimoyosController.dispose();
    super.dispose();
  }

  void _calcular() {
    final resultado = _controller.calcularCompra(
      paltosStr: _paltosController.text,
      limonesStr: _limonesController.text,
      chirimoyosStr: _chirimoyosController.text,
    );

    if (resultado['success']) {
      // Navegar a la pantalla de resultados con los datos
      Navigator.pushNamed(
        context,
        AppRoutes.treeResult,
        arguments: resultado['data'],
      );
    } else {
      // Mostrar error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(resultado['error']),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  void _limpiar() {
    setState(() {
      _paltosController.clear();
      _limonesController.clear();
      _chirimoyosController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora de Árboles')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 10),
              TreeForm(
                paltosController: _paltosController,
                limonesController: _limonesController,
                chirimoyosController: _chirimoyosController,
              ),
              const SizedBox(height: 30),
              PrimaryButton(
                text: 'Calcular Total',
                onPressed: _calcular,
                icon: Icons.calculate,
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: _limpiar,
                child: const Text('Limpiar campos'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
