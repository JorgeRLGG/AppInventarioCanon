import 'package:canon_track/data/inventory_seed.dart';
import 'package:canon_track/models/inventory_item.dart';
import 'package:canon_track/models/inventory_movement.dart';
import 'package:canon_track/models/product_update_result.dart';
import 'package:canon_track/screens/add_product_page.dart';
import 'package:canon_track/screens/movement_history_page.dart';
import 'package:canon_track/screens/product_detail_page.dart';
import 'package:canon_track/screens/scanner_page.dart';
import 'package:canon_track/services/local_inventory_storage.dart';
import 'package:canon_track/widgets/empty_movements_card.dart';
import 'package:canon_track/widgets/inventory_tile.dart';
import 'package:canon_track/widgets/movement_tile.dart';
import 'package:canon_track/widgets/summary_card.dart';
import 'package:flutter/material.dart';

class InventoryHomePage extends StatefulWidget {
  const InventoryHomePage({super.key});

  @override
  State<InventoryHomePage> createState() => _InventoryHomePageState();
}

class _InventoryHomePageState extends State<InventoryHomePage> {
  List<InventoryItem> _items = List.of(initialInventoryItems);

  List<InventoryMovement> _movements = [];

  @override
  void initState() {
    super.initState();
    _items = LocalInventoryStorage.loadItems();
    _movements = LocalInventoryStorage.loadMovements();
  }

  int get _totalStock => _items.fold(0, (total, item) => total + item.stock);

  int get _lowStockCount =>
      _items.where((item) => item.stock <= item.minimumStock).length;

  void _reloadLocalData() {
    setState(() {
      _items = LocalInventoryStorage.loadItems();
      _movements = LocalInventoryStorage.loadMovements();
    });
  }

  void _openItem(InventoryItem item) async {
    final result = await Navigator.of(context).push<ProductUpdateResult>(
      MaterialPageRoute(builder: (_) => ProductDetailPage(item: item)),
    );

    if (result == null) return;

    setState(() {
      final index = _items.indexWhere((item) => item.id == result.item.id);
      _items[index] = result.item;
      _movements.insert(0, result.movement);
    });

    await LocalInventoryStorage.saveItem(result.item);
    await LocalInventoryStorage.addMovement(result.movement);
  }

  Future<void> _openHistory() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => MovementHistoryPage(movements: List.of(_movements)),
      ),
    );

    if (!mounted) return;

    _reloadLocalData();
  }

  Future<void> _addProduct() async {
    final newItem = await Navigator.of(context).push<InventoryItem>(
      MaterialPageRoute(
        builder: (_) =>
            AddProductPage(existingIds: _items.map((item) => item.id).toSet()),
      ),
    );

    if (!mounted || newItem == null) return;

    setState(() {
      _items.add(newItem);
    });

    await LocalInventoryStorage.saveItem(newItem);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${newItem.name} fue agregado al inventario.')),
    );
  }

  Future<void> _scanCode() async {
    final scannedCode = await Navigator.of(
      context,
    ).push<String>(MaterialPageRoute(builder: (_) => const ScannerPage()));

    if (!mounted || scannedCode == null) return;

    final scannedItem = _items
        .where((item) => item.id == scannedCode)
        .firstOrNull;

    if (scannedItem == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No encontramos producto para: $scannedCode')),
      );
      return;
    }

    _openItem(scannedItem);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CanonTrack'),
        actions: [
          IconButton(
            onPressed: _addProduct,
            tooltip: 'Agregar producto',
            icon: const Icon(Icons.add_box_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Control de inventario',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              'Escanea, consulta y actualiza stock en segundos.',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: const Color(0xFF667085)),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _addProduct,
                    icon: const Icon(Icons.add_box_outlined),
                    label: const Text('Nuevo producto'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _scanCode,
                    icon: const Icon(Icons.qr_code_scanner),
                    label: const Text('Escanear'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: SummaryCard(
                    label: 'Piezas',
                    value: _totalStock.toString(),
                    icon: Icons.inventory_2_outlined,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SummaryCard(
                    label: 'Bajo stock',
                    value: _lowStockCount.toString(),
                    icon: Icons.warning_amber_rounded,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Inventario',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            for (final item in _items) ...[
              InventoryTile(item: item, onTap: () => _openItem(item)),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Movimientos recientes',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: _openHistory,
                  icon: const Icon(Icons.history),
                  label: const Text('Ver todo'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_movements.isEmpty)
              const EmptyMovementsCard()
            else
              for (final movement in _movements.take(5)) ...[
                MovementTile(movement: movement),
                const SizedBox(height: 12),
              ],
          ],
        ),
      ),
    );
  }
}
