import 'package:canon_track/models/inventory_movement.dart';
import 'package:canon_track/widgets/empty_movements_card.dart';
import 'package:canon_track/widgets/movement_tile.dart';
import 'package:flutter/material.dart';

class MovementHistoryPage extends StatelessWidget {
  const MovementHistoryPage({super.key, required this.movements});

  final List<InventoryMovement> movements;

  int get _entryCount =>
      movements.where((movement) => movement.type == MovementType.entry).length;

  int get _exitCount =>
      movements.where((movement) => movement.type == MovementType.exit).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Historial')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Movimientos',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              'Consulta las entradas y salidas registradas en este dispositivo.',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: const Color(0xFF667085)),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _HistoryCounter(
                    label: 'Entradas',
                    value: _entryCount.toString(),
                    icon: Icons.add_circle_outline,
                    color: const Color(0xFF027A48),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _HistoryCounter(
                    label: 'Salidas',
                    value: _exitCount.toString(),
                    icon: Icons.remove_circle_outline,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            if (movements.isEmpty)
              const EmptyMovementsCard()
            else
              for (final movement in movements) ...[
                MovementTile(movement: movement),
                const SizedBox(height: 12),
              ],
          ],
        ),
      ),
    );
  }
}

class _HistoryCounter extends StatelessWidget {
  const _HistoryCounter({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 12),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: const Color(0xFF667085)),
            ),
          ],
        ),
      ),
    );
  }
}
