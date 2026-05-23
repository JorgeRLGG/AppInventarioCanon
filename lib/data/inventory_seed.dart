import 'package:canon_track/models/inventory_item.dart';

const initialInventoryItems = [
  InventoryItem(
    id: 'QR-TONER-001',
    name: 'Toner Canon GPR-55 Negro',
    location: 'Almacen A',
    stock: 12,
    minimumStock: 4,
  ),
  InventoryItem(
    id: 'QR-DRUM-002',
    name: 'Unidad de imagen Canon C-EXV',
    location: 'Almacen B',
    stock: 3,
    minimumStock: 5,
  ),
  InventoryItem(
    id: 'QR-KIT-003',
    name: 'Kit de mantenimiento IR Advance',
    location: 'Soporte tecnico',
    stock: 8,
    minimumStock: 2,
  ),
];
