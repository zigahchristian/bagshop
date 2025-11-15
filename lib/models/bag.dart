class Bag {
  final String name;
  final String description;
  final double price;
  final String size;
  final String color;
  final String image;

  Bag({
    required this.name,
    required this.description,
    required this.price,
    required this.size,
    required this.color,
    required this.image,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Bag &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          price == other.price;

  @override
  int get hashCode => name.hashCode ^ price.hashCode;
}
