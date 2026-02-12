import 'package:flutter/material.dart';

class E06Ui extends StatefulWidget {
  const E06Ui({super.key});

  @override
  State<E06Ui> createState() => _E06UiState();
}

class _E06UiState extends State<E06Ui> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. ส่วนหัว

            Stack(
              children: [
                // รูปภาพพื้นหลัง
                Container(
                  height: 300,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/Emain.png'), // รูปส้ม
                      fit: BoxFit.cover, // เต็มขอบซ้ายขวา
                    ),
                  ),
                ),
                // ปุ่มย้อนกลับ
                Positioned(
                  top: 50,
                  left: 20,
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white, // สีขาว
                      size: 30,
                    ),
                  ),
                ),
              ],
            ),

            // 2. เนื้อหา (ฟอร์ม)

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // ชิดซ้าย
                children: [
                  const SizedBox(height: 30),

                  // หัวข้อ
                  const Text(
                    "Create New Password",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "Enter new password",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 30),

                  //Enter New password
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: 'Enter New password',
                      hintStyle: TextStyle(color: Colors.grey[400]),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 18, horizontal: 20),
                      // กรอบปกติ (Unfocused)
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.0),
                        borderSide: const BorderSide(
                            color: Color(0xFFFFB300)), // สีเหลือง
                      ),
                      // กรอบตอนกด
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.0),
                        borderSide: const BorderSide(
                            color: Color(0xFFFFB300), width: 2),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Confirm password
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: 'Confirm password',
                      hintStyle: TextStyle(color: Colors.grey[400]),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 18, horizontal: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.0),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ปุ่ม Submit
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF9A825), // สีส้ม
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Submit',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50), // ระยะห่างขอบล่าง
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
