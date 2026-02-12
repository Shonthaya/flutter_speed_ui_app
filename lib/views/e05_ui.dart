import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_awsome_app/views/e06_ui.dart'; // *จำเป็นต้องมีบรรทัดนี้เพื่อใช้ inputFormatters*

class E05Ui extends StatefulWidget {
  const E05Ui({super.key});

  @override
  State<E05Ui> createState() => _E05UiState();
}

class _E05UiState extends State<E05Ui> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //  ส่วนหัว

              Stack(
                alignment: Alignment.centerLeft,
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFF3E0),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back_ios_new,
                          color: Colors.orange, size: 20),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Column(
                      children: [
                        const Text(
                          "OTP Verification",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        Container(
                          width: 140,
                          height: 2,
                          color: Colors.blue,
                          margin: const EdgeInsets.only(top: 4),
                        )
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              //  รูปภาพ

              Center(
                child: Image.asset(
                  'assets/images/E05photo.png',
                  height: 250,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 30),

              // ข้อความ

              const Text(
                "Enter OTP",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "An 4 digit code has been sent to your\nemail",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 30),

              //  ช่องกรอก OTP

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(4, (index) {
                  return Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 208, 202, 202),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number, // คีย์บอร์ดตัวเลข

                      // *** ล็อกให้กรอกได้เฉพาะตัวเลขเท่านั้น ***
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(1), // จำกัด 1 ตัวอักษร
                        FilteringTextInputFormatter
                            .digitsOnly, // รับแค่ตัวเลข 0-9
                      ],

                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                      decoration: const InputDecoration(
                        counterText: "", // ซ่อนตัวนับ
                        border: InputBorder.none, // ไม่มีเส้นขอบ
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 20),

              // นับถอยหลัง

              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "You should recieve the OTP in ",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const Text(
                    "30 Second",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              //  ปุ่ม Verify

              SizedBox(
                height: 50,
              ),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const E06Ui(),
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
                  child: const Text(
                    "Verify",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
