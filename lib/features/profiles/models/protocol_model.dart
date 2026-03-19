class ProtocolModel {
  final String id;
  final String name;
  final Map<String, dynamic> details; // Chứa under_65, over_65 hoặc default

  ProtocolModel({required this.id, required this.name, required this.details});
}