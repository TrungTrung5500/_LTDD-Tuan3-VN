import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: GroupInfoScreen(),
  ));
}

class GroupInfoScreen extends StatelessWidget {
  const GroupInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thông tin Nhóm"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[100], // Màu nền xám nhạt
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- PHẦN 1: THÔNG TIN CHUNG CỦA NHÓM ---
            Card(
              elevation: 5, // Đổ bóng
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              color: Colors.teal, // Màu nền thẻ nhóm
              child: const Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Text(
                      "NHÓM: SUPER FLUTTER",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    SizedBox(height: 10),
                    Divider(color: Colors.white54),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _GroupStat(icon: Icons.vpn_key, label: "Mã nhóm", value: "GRP_05"),
                        _GroupStat(icon: Icons.group, label: "Thành viên", value: "3 Sinh viên"),
                      ],
                    )
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 25),
            
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("DANH SÁCH THÀNH VIÊN:", 
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal)),
            ),
            const SizedBox(height: 10),

            // --- PHẦN 2: DANH SÁCH 3 THÀNH VIÊN ---
            Expanded(
              child: ListView(
                children: const [
                  // Thành viên 1: Nhóm trưởng
                  MemberCard(
                    avatarUrl: "https://i.pravatar.cc/300?img=33", // Ảnh nam
                    name: "Nguyễn Văn A",
                    studentId: "2001210011",
                    role: "Nhóm Trưởng",
                    isLeader: true, // Đánh dấu là Leader
                  ),
                  
                  SizedBox(height: 10),

                  // Thành viên 2
                  MemberCard(
                    avatarUrl: "https://i.pravatar.cc/300?img=5", // Ảnh nữ
                    name: "Trần Thị B",
                    studentId: "2001210022",
                    role: "Thành viên",
                    isLeader: false,
                  ),

                  SizedBox(height: 10),

                  // Thành viên 3
                  MemberCard(
                    avatarUrl: "https://i.pravatar.cc/300?img=11", // Ảnh nam
                    name: "Lê Văn C",
                    studentId: "2001210033",
                    role: "Thành viên",
                    isLeader: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget phụ: Hiển thị thông số nhóm (Mã nhóm, Số lượng)
class _GroupStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _GroupStat({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 30),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: Colors.white70)),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }
}

// Widget phụ: Thẻ thành viên (Để tái sử dụng code)
class MemberCard extends StatelessWidget {
  final String avatarUrl;
  final String name;
  final String studentId;
  final String role;
  final bool isLeader;

  const MemberCard({
    super.key,
    required this.avatarUrl,
    required this.name,
    required this.studentId,
    required this.role,
    required this.isLeader,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: isLeader ? const BorderSide(color: Colors.orange, width: 2) : BorderSide.none, // Viền cam nếu là Leader
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        leading: CircleAvatar(
          radius: 25,
          backgroundImage: NetworkImage(avatarUrl),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text("MSSV: $studentId"),
            const SizedBox(height: 4),
            // Badge Vai trò
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: isLeader ? Colors.orange : Colors.blueGrey[100],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                role,
                style: TextStyle(
                  fontSize: 12, 
                  color: isLeader ? Colors.white : Colors.black87,
                  fontWeight: isLeader ? FontWeight.bold : FontWeight.normal
                ),
              ),
            )
          ],
        ),
        trailing: isLeader 
            ? const Icon(Icons.star, color: Colors.orange, size: 30) // Ngôi sao cho nhóm trưởng
            : const Icon(Icons.person, color: Colors.grey),
      ),
    );
  }
}