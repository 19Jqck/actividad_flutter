import 'package:flutter/material.dart';
import 'ventas_model.dart';

class ResumenScreen extends StatelessWidget {
  final VentaModel venta;

  const ResumenScreen({super.key, required this.venta});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resumen de Compra')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text(
              'Detalles de la Transacción',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            _buildFila('Cliente:', venta.cliente),
            _buildFila('Producto:', venta.producto),
            _buildFila('Categoría:', venta.categoria),
            _buildFila('Cantidad:', '${venta.cantidad} unidades'),
            _buildFila(
              'Precio Unitario:',
              'S/ ${venta.precioUnitario.toStringAsFixed(2)}',
            ),
            const Divider(),
            const Text(
              'Cálculos Finales',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            _buildFila('Subtotal:', 'S/ ${venta.subtotal.toStringAsFixed(2)}'),
            _buildFila(
              'Descuento aplicado:',
              'S/ ${venta.descuento.toStringAsFixed(2)}',
            ),
            _buildFila(
              'Costo de envío:',
              'S/ ${venta.costoEnvio.toStringAsFixed(2)}',
            ),
            _buildFila('Bono obtenido:', venta.bonoTecnologico),
            const Divider(),
            _buildFila(
              'Monto Final a Pagar:',
              'S/ ${venta.montoFinal.toStringAsFixed(2)}',
              esDestacado: true,
            ),
            const SizedBox(height: 20),
            // Mensaje final que agrupa tipo de cliente y cupón
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.blue.shade50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mensaje para el cliente:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade900,
                    ),
                  ),
                  Text('- Usted es catalogado como: ${venta.tipoCliente}'),
                  Text('- Beneficio extra: ${venta.cuponProximaCompra}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para no repetir código visual
  Widget _buildFila(String etiqueta, String valor, {bool esDestacado = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            etiqueta,
            style: TextStyle(
              fontWeight: esDestacado ? FontWeight.bold : FontWeight.normal,
              fontSize: esDestacado ? 18 : 16,
            ),
          ),
          Text(
            valor,
            style: TextStyle(
              fontWeight: esDestacado ? FontWeight.bold : FontWeight.w500,
              fontSize: esDestacado ? 18 : 16,
              color: esDestacado ? Colors.green.shade700 : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
