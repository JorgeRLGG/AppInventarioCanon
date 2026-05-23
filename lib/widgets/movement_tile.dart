import 'package:canon_track/models/inventory_movement.dart';
import 'package:canon_track/utils/date_format.dart';
import 'package:flutter/material.dart';

class MovementTile extends StatelessWidget {
  const MovementTile({super.key, required this.movement});

  final InventoryMovement movement;

  @override
  Widget build(BuildContext context) {
    final color = movement.type == MovementType.entry
        ? const Color(0xFF027A48)
        : Theme.of(context).colorScheme.primary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(movement.type.icon, color: color),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movement.itemName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${movement.type.label} - ${formatDateTime(movement.createdAt)}',
                    style: const TextStyle(color: Color(0xFF667085)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              movement.signedQuantity,
              style: TextStyle(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
