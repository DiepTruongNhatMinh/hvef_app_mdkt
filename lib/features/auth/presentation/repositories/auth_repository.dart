import '../../../../core/database/database_service.dart';

class AuthRepository {
  final _dbService = DatabaseService();

  // Hàm này chính là "Cái vỏ". 
  // Hiện tại nó check SQL local, sau này bạn đổi code trong này thành gọi API Python.
  Future<bool> loginDevice(String deviceId, String password) async {
    final db = await _dbService.database;
    
    // Giả lập logic: Nếu là lần đầu thì cho đăng ký, nếu có rồi thì check pass
    List<Map<String, dynamic>> maps = await db.query(
      'device_account',
      where: 'device_id = ?',
      whereArgs: [deviceId],
    );

    if (maps.isEmpty) {
      // Chưa có thì lưu mới (Đăng ký máy)
      await db.insert('device_account', {
        'device_id': deviceId,
        'password': password,
      });
      return true;
    } else {
      // Có rồi thì so khớp pass (Lưu ý: Thực tế nên hash password nhé!)
      return maps.first['password'] == password;
    }
  }
  // Hàm thêm một thành viên mới vào máy
  Future<void> addProfile(String name, String role) async {
    final db = await _dbService.database;
    await db.insert('profiles', {
      'name': name,
      'role': role,
    });
  }
  // Hàm lấy danh sách tất cả thành viên từ SQL
  Future<List<Map<String, dynamic>>> getAllProfiles() async {
    final db = await _dbService.database;
    return await db.query('profiles');
  }
}