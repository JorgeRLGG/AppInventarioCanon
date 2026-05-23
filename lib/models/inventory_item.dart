class InventoryItem {
  const InventoryItem({
    required this.id,
    required this.name,
    required this.location,
    required this.stock,
    required this.minimumStock,
  });

  final String id;
  final String name;
  final String location;
  final int stock;
  final int minimumStock;

  InventoryItem copyWith({int? stock}) {
    return InventoryItem(
      id: id,
      name: name,
      location: location,
      stock: stock ?? this.stock,
      minimumStock: minimumStock,
    );
  }
}
