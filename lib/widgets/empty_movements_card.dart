import 'package:flutter/material.dart';

class EmptyMovementsCard extends StatelessWidget {
  const EmptyMovementsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.history, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Cuando guardes una entrada o salida aparecera aqui.',
                style: TextStyle(color: Color(0xFF667085)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
