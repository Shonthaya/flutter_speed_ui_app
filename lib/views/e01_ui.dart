import 'package:flutter/material.dart';
import 'package:flutter_awsome_app/views/e02_ui.dart';

class E01Ui extends StatefulWidget {
  const E01Ui({super.key});

  @override
  State<E01Ui> createState() => _E01UiState();
}

class _E01UiState extends State<E01Ui> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              //ปุ่มย้อนกลับ

              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.black,
                    size: 30, // ขนาดไอคอน
                  ),
                ),
              ),

              // 2. รูปภาพ
              Expanded(
                flex: 4,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  child: Image.asset(
                    'assets/images/E01photo.png', // *เช็คชื่อไฟล์ใน assets*
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              // 3. ข้อความ
              Column(
                children: [
                  const Text(
                    "BERRY JUICE",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900, // ตัวหนามาก
                      fontFamily: 'Serif',
                      color: Colors.black,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "A \"Moments of healthy sip\nThe best vitamin for your health",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w500,
                      height: 1.5, // ระยะห่างบรรทัด
                    ),
                  ),
                ],
              ),

              const Spacer(), // ดันปุ่มลงล่าง

              // 4. ปุ่ม Explore Now

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const E02Ui(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF9A825),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        "Explore Now",
                        style: TextStyle(
                          color: Colors.black, // ตัวหนังสือสีดำ
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white, // ลูกศรสีขาว
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40), // ระยะห่างจากขอบล่าง
            ],
          ),
        ),
      ),
    );
  }
}
