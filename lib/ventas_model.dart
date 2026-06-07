class VentaModel {
  final String cliente;
  final String producto;
  final String categoria;
  final int cantidad;
  final double precioUnitario;

  VentaModel({
    required this.cliente,
    required this.producto,
    required this.categoria,
    required this.cantidad,
    required this.precioUnitario,
  });

  // Regla 1: Cálculo del Subtotal
  double get subtotal => cantidad * precioUnitario;

  // Regla 2: Descuento por Monto de Compra
  double get descuento {
    if (subtotal > 5000) {
      return subtotal * 0.08;
    }
    return 0.0;
  }

  // Regla 3: Envío Gratuito
  double get costoEnvio {
    if (subtotal >= 3000) {
      return 0.0;
    }
    return 25.0;
  }

  // Regla 4: Bono Tecnológico
  String get bonoTecnologico {
    // Convertimos a minúsculas para evitar errores de tipeo
    if (categoria.toLowerCase() == 'computadoras') {
      return 'Mouse Gamer Gratis';
    }
    return 'Sin bono promocional';
  }

  // Cálculo del Monto final a pagar (Subtotal - Descuento + Envío)
  double get montoFinal => (subtotal - descuento) + costoEnvio;

  // Regla 5: Cliente Preferencial
  String get tipoCliente {
    if (montoFinal > 6000) {
      return 'Cliente Preferencial';
    }
    return 'Cliente Regular';
  }

  // Regla 6: Cupón para Próxima Compra
  String get cuponProximaCompra {
    if (cantidad >= 2) {
      return 'Cupón de descuento de S/100 para próxima compra';
    }
    return 'No obtiene cupón';
  }
}
