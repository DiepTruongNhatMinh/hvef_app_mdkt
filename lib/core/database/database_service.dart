import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  // Singleton pattern: Đảm bảo toàn bộ app chỉ có 1 thực thể database duy nhất
  static final DatabaseService _instance = DatabaseService._internal();
  static Database? _database;

  DatabaseService._internal();

  factory DatabaseService() => _instance;

  // Hàm getter để lấy database, nếu chưa có thì khởi tạo
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    // Lấy đường dẫn thư mục lưu trữ database trên điện thoại
    String path = join(await getDatabasesPath(), 'hvef_therapy.db');
    
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // 1. Bảng lưu thông tin thiết bị (Account máy)
        await db.execute('''
          CREATE TABLE device_account(
            device_id TEXT PRIMARY KEY,
            password TEXT
          )
        ''');

        // 2. Bảng lưu danh sách các Profile (Thành viên dùng chung máy)
        await db.execute('''
          CREATE TABLE profiles(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            role TEXT
          )
        ''');

        // 3. Bảng lưu lịch sử điều trị (Sau này kết nối ESP32 sẽ lưu vào đây)
        await db.execute('''
          CREATE TABLE therapy_history(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            profile_id INTEGER,
            mode_index INTEGER,
            duration INTEGER,
            timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
            FOREIGN KEY (profile_id) REFERENCES profiles (id)
          )
        ''');
      },
    );
  }
}