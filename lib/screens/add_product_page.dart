import 'package:canon_track/models/inventory_item.dart';
import 'package:canon_track/screens/scanner_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key, required this.existingIds});

  final Set<String> existingIds;

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _stockController = TextEditingController(text: '0');
  final _minimumStockController = TextEditingController(text: '1');

  @override
  void dispose() {
    _codeController.dispose();
    _nameController.dispose();
    _locationController.dispose();
    _stockController.dispose();
    _minimumStockController.dispose();
    super.dispose();
  }

  Future<void> _scanCode() async {
    final code = await Navigator.of(
      context,
    ).push<String>(MaterialPageRoute(builder: (_) => const ScannerPage()));

    if (!mounted || code == null) return;

    setState(() {
      _codeController.text = code;
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final item = InventoryItem(
      id: _codeController.text.trim(),
      name: _nameController.text.trim(),
      location: _locationController.text.trim(),
      stock: int.parse(_stockController.text.trim()),
      minimumStock: int.parse(_minimumStockController.text.trim()),
    );

    Navigator.of(context).pop(item);
  }

  String? _validateRequired(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Campo requerido';
    }

    return null;
  }

  String? _validateCode(String? value) {
    final requiredError = _validateRequired(value);
    if (requiredError != null) return requiredError;

    final code = value!.trim();
    if (widget.existingIds.contains(code)) {
      return 'Este codigo ya existe';
    }

    return null;
  }

  String? _validateNumber(String? value) {
    final requiredError = _validateRequired(value);
    if (requiredError != null) return requiredError;

    final number = int.tryParse(value!.trim());
    if (number == null || number < 0) {
      return 'Ingresa un numero valido';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo producto')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                'Alta de producto',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Registra el codigo, nombre y stock inicial del producto.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF667085),
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _codeController,
                decoration: InputDecoration(
                  labelText: 'Codigo QR o barras',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: _scanCode,
                    tooltip: 'Escanear codigo',
                    icon: const Icon(Icons.qr_code_scanner),
                  ),
                ),
                textInputAction: TextInputAction.next,
                validator: _validateCode,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                validator: _validateRequired,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'Ubicacion',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                validator: _validateRequired,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _stockController,
                      decoration: const InputDecoration(
                        labelText: 'Stock inicial',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      textInputAction: TextInputAction.next,
                      validator: _validateNumber,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _minimumStockController,
                      decoration: const InputDecoration(
                        labelText: 'Stock minimo',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: _validateNumber,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save_outlined),
                label: const Text('Guardar producto'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
