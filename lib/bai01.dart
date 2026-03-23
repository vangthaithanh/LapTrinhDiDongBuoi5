import 'package:flutter/material.dart';

class Bai1 extends StatefulWidget {
  const Bai1({super.key});

  @override
  State<Bai1> createState() => _Bai1State();
}

class _Bai1State extends State<Bai1> {
  final List<String> categories = ["Đồ án", "KLKS", "Luận văn", "Khác"];
  final List<Map<String, dynamic>> items = [
    {"title": "Công nghệ phần mềm", "subtitle": "Phát triển các ứng dụng giải quyết các vấn đề thực tế", "icon": Icons.home},
    {"title": "Hệ thống thông tin", "subtitle": "Phát triển các kỹ thuật xử lý thông tin trong tổ chức", "icon": Icons.business},
    {"title": "Mạng máy tính", "subtitle": "Xử lý các vấn đề liên quan đến mạng máy tính", "icon": Icons.router},
    {"title": "An toàn thông tin", "subtitle": "Thiết kế và đảm bảo an toàn cho hệ thống máy tính", "icon": Icons.security},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ListView Demo"),
        backgroundColor: Colors.orange,
        leading: const Icon(Icons.home),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
            color: Colors.blue,
            child: const Text(
              "Chọn loại đề tài",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          SizedBox(
            height: 130,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.deepPurple,
                    child: Text(
                      categories[index],
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
            color: Colors.blue,
            child: const Text(
              "Chọn chuyên ngành thực hiện",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD9D9D9),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.black45),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                    leading: Icon(items[index]['icon'], color: Colors.black87, size: 30),
                    title: Text(
                      items[index]['title'],
                      style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Text(
                      items[index]['subtitle'],
                      style: const TextStyle(color: Colors.black54),
                    ),
                    trailing: const Icon(Icons.arrow_forward, color: Colors.black87),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}