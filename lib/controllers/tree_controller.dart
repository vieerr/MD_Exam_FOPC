import '../models/tree_model.dart';

/// Controlador para el cálculo de árboles
/// Actúa como intermediario entre la vista y el modelo
class TreeController {
  TreeModel? _model;

  /// Valida y procesa los datos ingresados por el usuario
  Map<String, dynamic> calcularCompra({
    required String paltosStr,
    required String limonesStr,
    required String chirimoyosStr,
  }) {
    try {
      // Validar que no estén vacíos
      if (paltosStr.isEmpty && limonesStr.isEmpty && chirimoyosStr.isEmpty) {
        return {
          'success': false,
          'error': 'Debe ingresar al menos una cantidad de árboles',
        };
      }

      // Convertir a enteros (si está vacío, usar 0)
      int paltos = paltosStr.isEmpty ? 0 : int.parse(paltosStr);
      int limones = limonesStr.isEmpty ? 0 : int.parse(limonesStr);
      int chirimoyos = chirimoyosStr.isEmpty ? 0 : int.parse(chirimoyosStr);

      // Validar que no sean negativos
      if (paltos < 0 || limones < 0 || chirimoyos < 0) {
        return {
          'success': false,
          'error': 'Las cantidades no pueden ser negativas',
        };
      }

      // Validar que al menos uno sea mayor a cero
      if (paltos == 0 && limones == 0 && chirimoyos == 0) {
        return {
          'success': false,
          'error': 'Debe ingresar al menos una cantidad mayor a cero',
        };
      }

      // Crear el modelo y calcular
      _model = TreeModel(
        cantidadPaltos: paltos,
        cantidadLimones: limones,
        cantidadChirimoyos: chirimoyos,
      );

      Map<String, dynamic> resultado = _model!.calcularTotal();

      return {'success': true, 'data': resultado};
    } on FormatException {
      return {
        'success': false,
        'error': 'Por favor, ingrese solo números válidos',
      };
    } catch (e) {
      return {
        'success': false,
        'error': 'Error al procesar los datos: ${e.toString()}',
      };
    }
  }

  /// Formatea un monto en pesos chilenos
  String formatearMonto(double monto) {
    return '\$${monto.toStringAsFixed(2)}';
  }

  /// Formatea un porcentaje
  String formatearPorcentaje(double porcentaje) {
    return '${(porcentaje * 100).toStringAsFixed(1)}%';
  }

  /// Genera un mensaje formateado con el resultado
  String generarMensajeResultado(Map<String, dynamic> resultado) {
    StringBuffer mensaje = StringBuffer();

    mensaje.writeln('DETALLE DE LA COMPRA');
    mensaje.writeln('═' * 40);
    mensaje.writeln('Total de árboles: ${resultado['totalArboles']}');
    mensaje.writeln(
      'Subtotal: ${formatearMonto(resultado['subtotalGeneral'])}',
    );
    mensaje.writeln('');

    // Descuentos por tipo
    mensaje.writeln('DESCUENTOS POR TIPO:');
    Map<String, dynamic> descuentos = resultado['descuentos'];

    if (descuentos['paltos']['cantidad'] > 0) {
      mensaje.writeln(
        '  • Paltos (${descuentos['paltos']['cantidad']}): ${formatearPorcentaje(descuentos['paltos']['porcentaje'])} = ${formatearMonto(descuentos['paltos']['monto'])}',
      );
    }
    if (descuentos['limones']['cantidad'] > 0) {
      mensaje.writeln(
        '  • Limones (${descuentos['limones']['cantidad']}): ${formatearPorcentaje(descuentos['limones']['porcentaje'])} = ${formatearMonto(descuentos['limones']['monto'])}',
      );
    }
    if (descuentos['chirimoyos']['cantidad'] > 0) {
      mensaje.writeln(
        '  • Chirimoyos (${descuentos['chirimoyos']['cantidad']}): ${formatearPorcentaje(descuentos['chirimoyos']['porcentaje'])} = ${formatearMonto(descuentos['chirimoyos']['monto'])}',
      );
    }

    // Descuento adicional
    if (resultado['descuentoAdicional']['aplicado']) {
      mensaje.writeln('');
      mensaje.writeln('DESCUENTO ADICIONAL (>1000 árboles):');
      mensaje.writeln(
        '  ${formatearPorcentaje(resultado['descuentoAdicional']['porcentaje'])} = ${formatearMonto(resultado['descuentoAdicional']['monto'])}',
      );
    }

    mensaje.writeln('');
    mensaje.writeln(
      'Subtotal con descuentos: ${formatearMonto(resultado['totalAntesIVA'])}',
    );
    mensaje.writeln(
      'IVA (${formatearPorcentaje(resultado['iva']['porcentaje'])}): ${formatearMonto(resultado['iva']['monto'])}',
    );
    mensaje.writeln('');
    mensaje.writeln('═' * 40);
    mensaje.writeln(
      'TOTAL A PAGAR: ${formatearMonto(resultado['totalFinal'])}',
    );

    return mensaje.toString();
  }
}
