import 'package:flutter/material.dart';

enum MovementType {
  entry,
  exit;

  String get label => switch (this) {
    MovementType.entry => 'Entrada',
    MovementType.exit => 'Salida',
  };

  IconData get icon => switch (this) {
    MovementType.entry => Icons.add_circle_outline,
    MovementType.exit => Icons.remove_circle_outline,
  };
}

class InventoryMovement {
  const InventoryMovement({
    required this.itemId,
    required this.itemName,
    required this.type,
    required this.quantity,
    required this.createdAt,
  });

  final String itemId;
  final String itemName;
  final MovementType type;
  final int quantity;
  final DateTime createdAt;

  String get signedQuantity =>
      type == MovementType.entry ? '+$quantity' : '-$quantity';
}
