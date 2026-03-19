import 'package:flutter/material.dart';
import '../models/profile_model.dart';
import 'package:hvef_app/features/auth/presentation/repositories/auth_repository.dart';

class ProfileSelectionScreen extends StatefulWidget {
  const ProfileSelectionScreen({super.key});

  @override
  State<ProfileSelectionScreen> createState() => _ProfileSelectionScreenState();
}

class _ProfileSelectionScreenState extends State<ProfileSelectionScreen> {
  final AuthRepository _authRepo = AuthRepository();
  List<ProfileModel> _profiles = [];

  @override
  void initState() {
    super.initState();
    _loadProfiles(); // Load dữ liệu từ SQL ngay khi mở màn hình
  }

  // Hàm lấy danh sách từ SQL
  Future<void> _loadProfiles() async {
    final data = await _authRepo.getAllProfiles();
    setState(() {
      _profiles = data.map((item) => ProfileModel(
        id: item['id'].toString(),
        name: item['name'],
        role: item['role'],
      )).toList();
    });
  }

  // Hàm hiển thị Dialog thêm thành viên
  void _showAddProfileDialog() {
    final nameController = TextEditingController();
    final roleController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Thêm thành viên mới"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Tên thành viên"),
            ),
            TextField(
              controller: roleController,
              decoration: const InputDecoration(labelText: "Vai trò (VD: Bố, Mẹ...)"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Hủy"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (nameController.text.isNotEmpty) {
                await _authRepo.addProfile(nameController.text, roleController.text);
                if (mounted) {
                  Navigator.pop(context);
                  _loadProfiles(); // Refresh lại danh sách sau khi lưu
                }
              }
            },
            child: const Text("Lưu"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ai đang điều trị?"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
          ),
          itemCount: _profiles.length + 1,
          itemBuilder: (context, index) {
            if (index < _profiles.length) {
              return _buildProfileCard(_profiles[index]);
            } else {
              return _buildAddButton();
            }
          },
        ),
      ),
    );
  }

  Widget _buildProfileCard(ProfileModel profile) {
    return InkWell(
      onTap: () {
        print("Đã chọn profile ID: ${profile.id} - Name: ${profile.name}");
        // Điều hướng sang Dashboard điều trị tại đây
      },
      child: Card(
        color: Colors.blueGrey[800],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.account_circle, size: 60, color: Colors.blueAccent),
            const SizedBox(height: 10),
            Text(profile.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(profile.role, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildAddButton() {
    return InkWell(
      onTap: _showAddProfileDialog, // Gọi hàm mở Dialog
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, style: BorderStyle.solid),
          borderRadius: BorderRadius.circular(15),
        ),
        child: const Icon(Icons.add, size: 40, color: Colors.grey),
      ),
    );
  }
}