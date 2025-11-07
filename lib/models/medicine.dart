class Medicine {
  final int id;
  final String name;
  final String type;
  final int stock;

  Medicine({
    required this.id,
    required this.name,
    required this.type,
    required this.stock,
  });

  factory Medicine.fromJson(Map<String, dynamic> json) => Medicine(
    id: int.parse(json['id'].toString()),
    name: json['name'],
    type: json['type'],
    stock: int.parse(json['stock'].toString()),
  );
}
