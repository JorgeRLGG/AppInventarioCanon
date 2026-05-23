import 'package:canon_track/data/inventory_seed.dart';
import 'package:canon_track/models/inventory_item.dart';
import 'package:canon_track/models/inventory_movement.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LocalInventoryStorage {
  LocalInventoryStorage._();

  static const _itemsBoxName = 'inventory_items';
  static const _movementsBoxName = 'inventory_movements';

  static late final Box<Map> _itemsBox;
  static late final Box<Map> _movementsBox;

  static Future<void> init({String? storagePath}) async {
    if (storagePath == null) {
      await Hive.initFlutter();
    } else {
      Hive.init(storagePath);
    }

    _itemsBox = await Hive.openBox<Map>(_itemsBoxName);
    _movementsBox = await Hive.openBox<Map>(_movementsBoxName);

    if (_itemsBox.isEmpty) {
      await saveItems(initialInventoryItems);
    }
  }

  static List<InventoryItem> loadItems() {
    return _itemsBox.values.map(_itemFromMap).toList();
  }

  static List<InventoryMovement> loadMovements() {
    return _movementsBox.values.map(_movementFromMap).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  static Future<void> saveItems(List<InventoryItem> items) async {
    final entries = {for (final item in items) item.id: _itemToMap(item)};

    await _itemsBox.putAll(entries);
  }

  static Future<void> saveItem(InventoryItem item) async {
    await _itemsBox.put(item.id, _itemToMap(item));
  }

  static Future<void> addMovement(InventoryMovement movement) async {
    final key =
        '${movement.createdAt.microsecondsSinceEpoch}-${movement.itemId}';
    await _movementsBox.put(key, _movementToMap(movement));
  }

  static Map<String, Object> _itemToMap(InventoryItem item) {
    return {
      'id': item.id,
      'name': item.name,
      'location': item.location,
      'stock': item.stock,
      'minimumStock': item.minimumStock,
    };
  }

  static InventoryItem _itemFromMap(Map map) {
    return InventoryItem(
      id: map['id'] as String,
      name: map['name'] as String,
      location: map['location'] as String,
      stock: map['stock'] as int,
      minimumStock: map['minimumStock'] as int,
    );
  }

  static Map<String, Object> _movementToMap(InventoryMovement movement) {
    return {
      'itemId': movement.itemId,
      'itemName': movement.itemName,
      'type': movement.type.name,
      'quantity': movement.quantity,
      'createdAt': movement.createdAt.toIso8601String(),
    };
  }

  static InventoryMovement _movementFromMap(Map map) {
    return InventoryMovement(
      itemId: map['itemId'] as String,
      itemName: map['itemName'] as String,
      type: MovementType.values.byName(map['type'] as String),
      quantity: map['quantity'] as int,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }
}
