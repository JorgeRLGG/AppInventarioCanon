import 'package:canon_track/models/inventory_item.dart';
import 'package:canon_track/models/inventory_movement.dart';

class ProductUpdateResult {
  const ProductUpdateResult({required this.item, required this.movement});

  final InventoryItem item;
  final InventoryMovement movement;
}
