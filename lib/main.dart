import 'package:flutter/material.dart';

// ฟังก์ชันหลักที่รันแอปพลิเคชัน Flutter
void main() {
  runApp(const MyApp());
}

// Widget หลักของแอปฯ ที่ใช้กำหนด Theme และ Routes
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo', // ชื่อแอปพลิเคชัน
      theme: ThemeData(
        // กำหนด Theme หลักของแอปฯ
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ), // เลือกสีหลัก
      ),
      initialRoute: '/', // กำหนดหน้าจอแรกที่เริ่มต้น
      routes: {
        // กำหนดเส้นทาง (Routes) สำหรับการนำทาง
        '/': (context) => const MyHomePage(), // หน้าจอหลัก (ข้อมูลส่วนตัว)
        '/second': (context) =>
            const SecondPage(), // หน้าจอที่สอง (โปรไฟล์แบบ TikTok)
      },
    );
  }
}

// ============================================
// หน้าจอหลัก: ข้อมูลส่วนตัว (MyHomePage)
// ============================================
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  // เมธอดสำหรับสร้าง Row ข้อมูลแต่ละรายการ
  Widget _buildInfoRow(
    IconData icon,
    Color bgColor,
    String label,
    String value,
  ) {
    return Container(
      padding: EdgeInsets.all(14), // ช่องว่างภายใน (Padding)
      decoration: BoxDecoration(
        color: Colors.grey[50], // สีพื้นหลังเทาอ่อนมาก
        borderRadius: BorderRadius.circular(12), // มุมโค้งมน
      ),
      child: Row(
        // จัดเรียงแนวนอน
        children: [
          // ส่วนของไอคอน
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: bgColor, // สีพื้นหลังไอคอนที่ส่งเข้ามา
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 28, color: Colors.grey[700]), // ไอคอน
          ),
          SizedBox(width: 15), // ช่องว่างระหว่างไอคอนกับข้อความ
          // ส่วนของข้อความ
          Expanded(
            // ใช้ Expanded เพื่อให้ Column นี้ใช้พื้นที่ที่เหลือทั้งหมด
            child: Column(
              // จัดเรียงแนวตั้ง
              crossAxisAlignment: CrossAxisAlignment.start, // จัดข้อความชิดซ้าย
              children: [
                Text(
                  label, // หัวข้อ/ป้ายกำกับ
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                SizedBox(height: 4),
                Text(
                  value, // ค่าของข้อมูล
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // พื้นที่ปลอดภัย (ไม่ทับ Notch/Status bar)
        child: Column(
          children: [
            // ส่วนหัว (Header)
            Container(
              decoration: BoxDecoration(
                color: Colors.teal[100],
              ), // พื้นหลังสีฟ้าอมเขียวอ่อน
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Center(
                child: Column(
                  children: [
                    Text(
                      "ข้อมูลส่วนตัว",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w500,
                        color: Colors.blueGrey[800],
                      ),
                    ),
                    SizedBox(height: 10),
                    // รูปโปรไฟล์
                    Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(80),
                      ),
                      child: ClipOval(
                        // ตัดรูปให้เป็นวงกลม
                        child: Image.network(
                          "https://preview.redd.it/some-8-bit-characters-i-did-a-long-time-ago-v0-flneh587u2ue1.png?format=png&auto=webp&s=884e31c1eeb3a5476c5e51e1d759f86acda1f6b0",
                          width: 150,
                          height: 150,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text("Thiraphat Jindasee"), // ชื่อ
                    Text("Thiraphat.Jindasee@e-tech.ac.th"), // อีเมล
                  ],
                ),
              ),
            ),

            // ส่วนข้อมูลรายการ
            Container(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "ข้อมูลส่วนตัว", // หัวข้อ
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 15),
                  // สร้างรายการข้อมูลแต่ละรายการ
                  _buildInfoRow(
                    Icons.phone,
                    Colors.green[100]!,
                    "เบอร์โทรศัพท์",
                    "099-399-9923",
                  ),
                  SizedBox(height: 12),
                  _buildInfoRow(
                    Icons.cake,
                    Colors.pink[100]!,
                    "วันเกิด",
                    "21 พฤษภาคม 2548",
                  ),
                  SizedBox(height: 12),
                  _buildInfoRow(
                    Icons.location_on,
                    Colors.orange[100]!,
                    "ที่อยู่",
                    "ชลบุรี",
                  ),
                  SizedBox(height: 12),
                  _buildInfoRow(
                    Icons.school,
                    Colors.purple[100]!,
                    "การศึกษา",
                    "วิทยาลัยเทคโนโลยีภาคตะวันออก (อีเทค)",
                  ),
                  SizedBox(height: 20),

                  // ปุ่มเปลี่ยนหน้า
                  SizedBox(
                    width: double.infinity, // ให้ปุ่มกว้างเต็มพื้นที่
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushNamed(
                        context,
                        '/second',
                      ), // กำหนด Action เมื่อกด (ไปหน้า second)
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[700],
                        padding: EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        "Change Page",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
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

// ============================================
// หน้าที่ 2: โปรไฟล์แบบ TikTok (SecondPage)
// ============================================
class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  // ฟังก์ชันช่วยสร้าง Column สถิติ เพื่อความสะอาดของโค้ด
  Widget _buildStatItem(String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20, // ปรับขนาดตัวเลขให้เด่นชัดตามรูป
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[400], // ใช้สีเทาอ่อนตามรูปตัวอย่าง
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false, // ลบปุ่มกดกลับออกเรียบร้อยแล้ว
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ส่วนที่ 1: รูปโปรไฟล์ + สถิติพร้อมเส้นคั่นแนวตั้ง
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  // --- รูปโปรไฟล์ ---
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey[300]!, width: 1),
                    ),
                    child: ClipOval(
                      child: Image.network(
                        "https://preview.redd.it/some-8-bit-characters-i-did-a-long-time-ago-v0-flneh587u2ue1.png?format=png&auto=webp&s=884e31c1eeb3a5476c5e51e1d759f86acda1f6b0",
                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // --- ส่วนสถิติ 3 ช่อง พร้อมเส้นคั่น ---
                  Expanded(
                    child: IntrinsicHeight(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildStatItem("5", "กำลังติดตาม"),
                          // เส้นคั่นที่ 1
                          VerticalDivider(
                            color: Colors.grey[300],
                            thickness: 1,
                            indent: 0,
                            endIndent: 0,
                          ),

                          _buildStatItem("23 K", "ผู้ติดตาม"),
                          // เส้นคั่นที่ 2
                          VerticalDivider(
                            color: Colors.grey[300],
                            thickness: 1,
                            indent: 0,
                            endIndent: 0,
                          ),

                          _buildStatItem("81 K", "ถูกใจและบันทึก"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ส่วนที่ 2: ชื่อและไอคอน Verified
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Text(
                    "Thiraphat Jindasee",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 5),
                  Icon(Icons.verified, color: Colors.blue[400], size: 18),
                ],
              ),
            ),

            const SizedBox(height: 5),

            // ส่วนที่ 3: TikTok ID
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Image.network(
                    "https://cdn.pixabay.com/photo/2021/06/15/12/28/tiktok-6338432_1280.png",
                    width: 12,
                    height: 12,
                  ),
                  const SizedBox(width: 5),
                  const Text("ืnorgornicky", style: TextStyle(fontSize: 14)),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ส่วนที่ 4: ปุ่ม Action
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellow[600],
                        foregroundColor: Colors.black,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text(
                        "ติดตาม",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.share,
                        color: Colors.black,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ส่วนที่ 5: รูปภาพแสดงผล
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        "https://preview.redd.it/trying-to-find-my-style-to-draw-cozy-toon-pictures-v0-llrrfb7himte1.jpeg?width=640&crop=smart&auto=webp&s=cd9813f84604a38f5a6fcb0305b3de6d1dbd2cf4",
                        height: 250,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQwP2P1bv500I4K_wiups0oW4VZn4CMvSWutA&s",
                        height: 250,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
