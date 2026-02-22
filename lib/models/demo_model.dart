
class DemoModel {
  final String name;
  final String description;

  DemoModel({required this.name, required this.description});

  factory DemoModel.fromJson(Map<String, dynamic> json) {
    return DemoModel(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
    };
  }
}