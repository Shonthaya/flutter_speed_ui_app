import 'package:flutter/material.dart';
import 'package:flutter_awsome_app/views/c02_ui.dart';
// อย่าลืม import ไฟล์ C03Ui ของคุณด้วยนะครับ (ถ้าอยู่คนละไฟล์)
// import 'c03_ui.dart';

class C01Ui extends StatefulWidget {
  const C01Ui({super.key});

  @override
  State<C01Ui> createState() => _C01UiState();
}

class _C01UiState extends State<C01Ui> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. ครอบด้วย GestureDetector เพื่อให้กดหน้าจอแล้วไปหน้าถัดไป
      body: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const C02Ui(), // เปลี่ยนไปหน้า C03Ui
            ),
          );
        },
        child: Stack(
          children: [
            // Layer 1: รูปภาพพื้นหลัง

            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                      'assets/images/C01Pagebackground.png'), // *อย่าลืมเช็คชื่อไฟล์รูป*
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Layer 2: เนื้อหา (โลโก้ + ข้อความ)

            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // โลโก้ตัว H
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Center(
                      child: Text(
                        "H",
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00C853),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // ข้อความ
                  const Text(
                    "HOPE FOR\nHUMANITY",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),

                  const SizedBox(height: 120),

                  const Text(
                    "Welcome to\nhope for humanity",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF006400),
                    ),
                  ),
                ],
              ),
            ),

            // Layer 3: ปุ่มย้อนกลับ (ตามที่คุณขอ)

            Positioned(
              top: 16,
              left: 16,
              child: SafeArea(
                //SafeArea กันติดขอบจอด้านบนเกินไป
                child: Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(Icons.arrow_back_ios_new,
                        size: 35.0, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
