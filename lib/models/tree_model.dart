/// Modelo para el cálculo de árboles
/// Contiene la lógica de negocio para calcular precios, descuentos e IVA
class TreeModel {
  static const double IVA = 0.15;

  // Precios unitarios sin IVA
  static const double PRECIO_PALTO = 1.2;
  static const double PRECIO_LIMON = 1.0;
  static const double PRECIO_CHIRIMOYO = 0.98;

  int cantidadPaltos;
  int cantidadLimones;
  int cantidadChirimoyos;

  TreeModel({
    this.cantidadPaltos = 0,
    this.cantidadLimones = 0,
    this.cantidadChirimoyos = 0,
  });

  /// Calcula el descuento según el tipo de árbol y la cantidad
  double _calcularDescuentoPorTipo(String tipo, int cantidad) {
    if (cantidad <= 100) {
      return 0.0;
    } else if (cantidad <= 300) {
      switch (tipo) {
        case 'palto':
          return 0.10; // 10%
        case 'limon':
          return 0.125; // 12.5%
        case 'chirimoyo':
          return 0.145; // 14.5%
        default:
          return 0.0;
      }
    } else {
      // Mayor a 300
      switch (tipo) {
        case 'palto':
          return 0.18; // 18%
        case 'limon':
          return 0.20; // 20%
        case 'chirimoyo':
          return 0.19; // 19%
        default:
          return 0.0;
      }
    }
  }

  /// Calcula el subtotal de un tipo de árbol sin descuentos
  double _calcularSubtotalTipo(
    String tipo,
    int cantidad,
    double precioUnitario,
  ) {
    return cantidad * precioUnitario;
  }

  /// Calcula el total de un tipo de árbol con su descuento aplicado
  Map<String, double> _calcularTotalConDescuento(
    String tipo,
    int cantidad,
    double precioUnitario,
  ) {
    double subtotal = _calcularSubtotalTipo(tipo, cantidad, precioUnitario);
    double porcentajeDescuento = _calcularDescuentoPorTipo(tipo, cantidad);
    double montoDescuento = subtotal * porcentajeDescuento;
    double totalConDescuento = subtotal - montoDescuento;

    return {
      'subtotal': subtotal,
      'porcentajeDescuento': porcentajeDescuento,
      'montoDescuento': montoDescuento,
      'total': totalConDescuento,
    };
  }

  /// Calcula el total de la compra
  Map<String, dynamic> calcularTotal() {
    // Calcular totales por tipo
    Map<String, double> paltos = _calcularTotalConDescuento(
      'palto',
      cantidadPaltos,
      PRECIO_PALTO,
    );
    Map<String, double> limones = _calcularTotalConDescuento(
      'limon',
      cantidadLimones,
      PRECIO_LIMON,
    );
    Map<String, double> chirimoyos = _calcularTotalConDescuento(
      'chirimoyo',
      cantidadChirimoyos,
      PRECIO_CHIRIMOYO,
    );

    // Sumar totales
    double subtotalGeneral =
        paltos['subtotal']! + limones['subtotal']! + chirimoyos['subtotal']!;
    double totalDescuentosPorTipo =
        paltos['montoDescuento']! +
        limones['montoDescuento']! +
        chirimoyos['montoDescuento']!;
    double totalDespuesDescuentosTipo =
        paltos['total']! + limones['total']! + chirimoyos['total']!;

    // Verificar descuento adicional por compra mayor a 1000 árboles
    int totalArboles = cantidadPaltos + cantidadLimones + cantidadChirimoyos;
    double descuentoAdicional = 0.0;
    double porcentajeDescuentoAdicional = 0.0;

    if (totalArboles > 1000) {
      porcentajeDescuentoAdicional = 0.15; // 15%
      descuentoAdicional =
          totalDespuesDescuentosTipo * porcentajeDescuentoAdicional;
    }

    double totalAntesIVA = totalDespuesDescuentosTipo - descuentoAdicional;
    double montoIVA = totalAntesIVA * IVA;
    double totalFinal = totalAntesIVA + montoIVA;

    return {
      'totalArboles': totalArboles,
      'subtotalGeneral': subtotalGeneral,
      'descuentos': {
        'paltos': {
          'cantidad': cantidadPaltos,
          'porcentaje': paltos['porcentajeDescuento']!,
          'monto': paltos['montoDescuento']!,
        },
        'limones': {
          'cantidad': cantidadLimones,
          'porcentaje': limones['porcentajeDescuento']!,
          'monto': limones['montoDescuento']!,
        },
        'chirimoyos': {
          'cantidad': cantidadChirimoyos,
          'porcentaje': chirimoyos['porcentajeDescuento']!,
          'monto': chirimoyos['montoDescuento']!,
        },
      },
      'totalDescuentosPorTipo': totalDescuentosPorTipo,
      'descuentoAdicional': {
        'aplicado': totalArboles > 1000,
        'porcentaje': porcentajeDescuentoAdicional,
        'monto': descuentoAdicional,
      },
      'totalAntesIVA': totalAntesIVA,
      'iva': {'porcentaje': IVA, 'monto': montoIVA},
      'totalFinal': totalFinal,
    };
  }

  /// Valida que al menos haya una cantidad mayor a cero
  bool tieneArbolesParaCalcular() {
    return cantidadPaltos > 0 || cantidadLimones > 0 || cantidadChirimoyos > 0;
  }
}
