class ItemsModel {
  final int id;
  final String name;
  final String itemCode;
  final String brand;
  final double? tax;
  ItemsModel({
    required this.id,
    required this.name,
    required this.itemCode,
    required this.brand,
    this.tax,
  });
  factory ItemsModel.fromJson(Map<String, dynamic> json) {
    return ItemsModel(
      id: json['id'],
      name: json['name'],
      itemCode: json['itemCode'],
      brand: json['brand'],
      tax: json['tax']?.toDouble(),
    );
  }
  factory ItemsModel.toJson(Map<String, dynamic> json) {
    return ItemsModel(
      id: json['id'],
      name: json['name'],
      itemCode: json['itemCode'],
      brand: json['brand'],
      tax: json['tax']?.toDouble(),
    );
  }
}
