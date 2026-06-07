import 'package:flutter/material.dart';
import 'ventas_model.dart';
import 'resumen_screen.dart';

class FormularioScreen extends StatefulWidget {
  const FormularioScreen({super.key});

  @override
  State<FormularioScreen> createState() => _FormularioScreenState();
}

class _FormularioScreenState extends State<FormularioScreen> {
  final _clienteCtrl = TextEditingController();
  final _productoCtrl = TextEditingController();
  final _cantidadCtrl = TextEditingController();
  final _precioCtrl = TextEditingController();

  String _categoriaSeleccionada = 'Computadoras';
  final List<String> _categorias = [
    'Computadoras',
    'Laptops',
    'Accesorios',
    'Móviles',
  ];

  void _procesarVenta() {
    // Validar que los campos numéricos no estén vacíos
    int cantidad = int.tryParse(_cantidadCtrl.text) ?? 0;
    double precio = double.tryParse(_precioCtrl.text) ?? 0.0;

    // Instanciamos el modelo con los datos
    final venta = VentaModel(
      cliente: _clienteCtrl.text,
      producto: _productoCtrl.text,
      categoria: _categoriaSeleccionada,
      cantidad: cantidad,
      precioUnitario: precio,
    );

    // Navegamos a la pantalla de resumen pasando el objeto 'venta'
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ResumenScreen(venta: venta)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de Venta - TechStore')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            TextField(
              controller: _clienteCtrl,
              decoration: const InputDecoration(
                labelText: 'Nombre del Cliente',
              ),
            ),
            TextField(
              controller: _productoCtrl,
              decoration: const InputDecoration(
                labelText: 'Producto Adquirido',
              ),
            ),
            DropdownButtonFormField<String>(
              value: _categoriaSeleccionada,
              items: _categorias.map((cat) {
                return DropdownMenuItem(value: cat, child: Text(cat));
              }).toList(),
              onChanged: (val) => setState(() => _categoriaSeleccionada = val!),
              decoration: const InputDecoration(
                labelText: 'Categoría del Producto',
              ),
            ),
            TextField(
              controller: _cantidadCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Cantidad Comprada'),
            ),
            TextField(
              controller: _precioCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Precio Unitario (S/)',
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _procesarVenta,
              child: const Text('Calcular y Ver Resumen'),
            ),
          ],
        ),
      ),
    );
  }
}
