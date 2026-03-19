import 'package:flutter/material.dart';
import 'package:hvef_app/features/profiles/models/protocol_model.dart';
class DashboardScreen extends StatelessWidget {
  final String profileName; // Nhận tên người dùng từ màn hình trước

  DashboardScreen({super.key, required this.profileName});

  // Chuyển dữ liệu phác đồ sang List Dart
  final List<ProtocolModel> protocols = [
    ProtocolModel(id: "NOI_TIET", name: "Nội Tiết", details: {"under_65": {"voltage": 14000, "wave": "A", "time": "60-90"}}),
    ProtocolModel(id: "TIET_NIEU", name: "Tiết Niệu", details: {"default": {"voltage": 14000, "wave": "B", "time": "60-90"}}),
    ProtocolModel(id: "THAN_KINH", name: "Thần Kinh", details: {"default": {"voltage": 14000, "wave": "A", "time": "30-90"}}),
    ProtocolModel(id: "TIM_MACH", name: "Tim Mạch", details: {"under_65": {"voltage": 14000, "wave": "C", "time": "30-60"}}),
    ProtocolModel(id: "HO_HAP", name: "Hô Hấp", details: {"under_65": {"voltage": 14000, "wave": "B", "time": "30-60"}}),
    ProtocolModel(id: "TIEU_HOA", name: "Tiêu Hóa", details: {"under_65": {"voltage": 9000, "wave": "A", "time": "60"}}),
    ProtocolModel(id: "TAI_MUI_HONG", name: "Tai - Mũi - Họng", details: {"default": {"voltage": 14000, "wave": "A", "time": "60-90"}}),
    ProtocolModel(id: "DA_LIEU", name: "Da Liễu", details: {"under_65": {"voltage": 14000, "wave": "A", "time": "60"}}),
    ProtocolModel(id: "CO_XUONG_KHOP", name: "Cơ - Xương - Khớp", details: {"default": {"voltage": 14000, "wave": "A", "time": "60-90"}}),
    ProtocolModel(id: "MO_THUA", name: "Đào thải mỡ", details: {"default": {"voltage": 2800, "wave": "IF-Optical", "time": "Liệu trình"}}),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Trị liệu: $profileName"),
        actions: [
          IconButton(icon: const Icon(Icons.bluetooth_connected, color: Colors.green), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text("Chọn phác đồ điều trị phù hợp", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: protocols.length,
              itemBuilder: (context, index) => _buildProtocolCard(context, protocols[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProtocolCard(BuildContext context, ProtocolModel protocol) {
    return InkWell(
      onTap: () => _showStartTreatmentDialog(context, protocol),
      child: Card(
        elevation: 4,
        color: Colors.indigo[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.medical_services_outlined, color: Colors.cyanAccent),
            const SizedBox(height: 8),
            Text(protocol.name, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  void _showStartTreatmentDialog(BuildContext context, ProtocolModel protocol) {
    // Logic lấy dữ liệu mặc định (tạm thời lấy under_65 hoặc default)
    var info = protocol.details['default'] ?? protocol.details['under_65'];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Bắt đầu: ${protocol.name}"),
        content: Text("Thông số:\n- Điện áp: ${info['voltage']}V\n- Sóng: ${info['wave']}\n- Thời gian: ${info['time']} phút"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Hủy")),
          ElevatedButton(
            onPressed: () {
              // TODO: Gửi lệnh JSON xuống ESP32 qua BLE/MQTT
              print("GỬI LỆNH: {mode: ${protocol.id}, volt: ${info['voltage']}}");
              Navigator.pop(context);
            }, 
            child: const Text("Bắt đầu")
          ),
        ],
      ),
    );
  }
}