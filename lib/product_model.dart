class Product {
  final String name;
  final String category;
  final String price;
  final String? productNo;
  final String? description;
  int quantity;

  Product({
    required this.name,
    required this.category,
    required this.price,
    this.productNo,
    this.description,
    this.quantity = 1,
  });
}
