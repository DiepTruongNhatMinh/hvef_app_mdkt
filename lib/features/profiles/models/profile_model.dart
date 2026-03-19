class ProfileModel {
  final String id;
  final String name;
  final String role; //"bố", "mẹ", ...

  ProfileModel({
    required this.id,
    required this.name,
    required this.role
  });
  // Sau này khi làm việc với SQL, sẽ cần hàm này để chuyển dữ liệu
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'role': role,
    };
  }
}