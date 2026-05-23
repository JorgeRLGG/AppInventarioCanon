import 'package:canon_track/models/inventory_item.dart';
import 'package:canon_track/models/inventory_movement.dart';
import 'package:canon_track/models/product_update_result.dart';
import 'package:flutter/material.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key, required this.item});

  final InventoryItem item;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  late final int _stock = widget.item.stock;
  int _quantity = 1;

  void _changeQuantity(int amount) {
    setState(() {
      _quantity = (_quantity + amount).clamp(1, 999);
    });
  }

  void _registerMovement(MovementType type) {
    final nextStock = switch (type) {
      MovementType.entry => _stock + _quantity,
      MovementType.exit => _stock - _quantity,
    };

    if (nextStock < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No puedes dejar stock negativo.')),
      );
      return;
    }

    final updatedItem = widget.item.copyWith(stock: nextStock);
    final movement = InventoryMovement(
      itemId: widget.item.id,
      itemName: widget.item.name,
      type: type,
      quantity: _quantity,
      createdAt: DateTime.now(),
    );

    Navigator.of(
      context,
    ).pop(ProductUpdateResult(item: updatedItem, movement: movement));
  }

  @override
  Widget build(BuildContext context) {
    final isLowStock = _stock <= widget.item.minimumStock;

    return Scaffold(
      appBar: AppBar(title: const Text('Producto')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.item.name,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.item.id,
                      style: const TextStyle(color: Color(0xFF667085)),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Stock actual',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          _stock.toString(),
                          style: Theme.of(context).textTheme.displayMedium
                              ?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(width: 12),
                        if (isLowStock)
                          const Chip(
                            label: Text('Bajo stock'),
                            avatar: Icon(Icons.warning_amber_rounded),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cantidad',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        IconButton.outlined(
                          onPressed: () => _changeQuantity(-1),
                          tooltip: 'Reducir cantidad',
                          icon: const Icon(Icons.remove),
                        ),
                        Expanded(
                          child: Text(
                            _quantity.toString(),
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(fontWeight: FontWeight.w900),
                          ),
                        ),
                        IconButton.outlined(
                          onPressed: () => _changeQuantity(1),
                          tooltip: 'Aumentar cantidad',
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () => _registerMovement(MovementType.entry),
              icon: const Icon(Icons.add_circle_outline),
              label: const Text('Registrar entrada'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => _registerMovement(MovementType.exit),
              icon: const Icon(Icons.remove_circle_outline),
              label: const Text('Registrar salida'),
            ),
          ],
        ),
      ),
    );
  }
}
