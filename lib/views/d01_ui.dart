import 'package:flutter/material.dart';
import 'package:flutter_awsome_app/views/d02_ui.dart';
import 'package:flutter_awsome_app/views/d07_ui.dart';

class D01Ui extends StatefulWidget {
  const D01Ui({super.key});

  @override
  State<D01Ui> createState() => _D01UiState();
}

class _D01UiState extends State<D01Ui> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Layer 1: ภาพพื้นหลัง

          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/D01PageUI.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Layer 2: โลโก้ (ขยับขึ้นไปข้างบนนิดหน่อย เพื่อหลบปุ่ม)

          Align(
            alignment: const Alignment(
                0, 0.2), // 0 คือกลางแนวนอน, -0.2 คือขยับขึ้นแนวดิ่งนิดหน่อย
            child: Image.asset(
              'assets/images/Branding.png',
              width: 150,
              height: 150,
              fit: BoxFit.contain,
            ),
          ),

          // Layer 3: กลุ่มปุ่มด้านล่าง

          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40, left: 20, right: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min, // ใช้ขนาดเท่าที่จำเป็น
                children: [
                  // ปุ่ม Login
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => D02Ui(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E232C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // ปุ่ม Register
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => D07Ui(),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.white,
                        side: const BorderSide(color: Color(0xFF1E232C)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        "Register",
                        style: TextStyle(
                          color: Color(0xFF1E232C),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ข้อความ
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Continue as a guest",
                      style: TextStyle(
                        color: Color(0xFF35C2C1),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline, // ขีดเส้นใต้
                        decorationColor: Color(0xFF35C2C1),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          //ปุ่มย้อนกลับ

          Positioned(
            top: 16,
            left: 16,
            child: SafeArea(
              child: InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  size: 35.0,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
